// Pure helpers for scan-food: the Gemini prompt/schema and output cleaning.
// Kept free of I/O so `deno test` can cover them.

export type Confidence = "high" | "check_portion";

export interface ScanItem {
  name: string;
  grams: number;
  kcal: number;
  protein_g: number;
  carbs_g: number;
  fat_g: number;
  confidence: Confidence;
  food_id: string | null;
}

export const MAX_ITEMS = 15;

export const PROMPT = `You are a nutrition assistant for a group of friends in India.
List each distinct food or drink visible in the photo.
For each item give:
- name: a short common name; prefer everyday Indian names when they apply
  (e.g. "Dal tadka", "Roti", "Jeera rice", "Paneer butter masala", "Raita").
- grams: your estimate of the visible portion in grams.
- kcal, protein_g, carbs_g, fat_g: for that whole portion (not per 100 g).
- confidence: "high" if the item and its portion are clear, otherwise "check_portion".
Count separate pieces of the same food as one item with their total grams.
If there is no food in the photo, return an empty items list.`;

/** Gemini responseSchema (OpenAPI subset). */
export const SCAN_SCHEMA = {
  type: "OBJECT",
  properties: {
    items: {
      type: "ARRAY",
      items: {
        type: "OBJECT",
        properties: {
          name: { type: "STRING" },
          grams: { type: "NUMBER" },
          kcal: { type: "NUMBER" },
          protein_g: { type: "NUMBER" },
          carbs_g: { type: "NUMBER" },
          fat_g: { type: "NUMBER" },
          confidence: { type: "STRING", enum: ["high", "check_portion"] },
        },
        required: [
          "name",
          "grams",
          "kcal",
          "protein_g",
          "carbs_g",
          "fat_g",
          "confidence",
        ],
      },
    },
  },
  required: ["items"],
};

function clamp(value: unknown, min: number, max: number): number {
  const n = typeof value === "number" ? value : Number(value);
  if (!Number.isFinite(n)) return min;
  return Math.round(Math.min(Math.max(n, min), max) * 10) / 10;
}

/**
 * Turns whatever the model returned into at most MAX_ITEMS sane items.
 * Accepts `{items: [...]}` or a bare array; drops entries without a name.
 */
export function cleanItems(raw: unknown): ScanItem[] {
  const list = Array.isArray(raw)
    ? raw
    : Array.isArray((raw as { items?: unknown })?.items)
    ? (raw as { items: unknown[] }).items
    : [];
  const items: ScanItem[] = [];
  for (const entry of list) {
    if (items.length >= MAX_ITEMS) break;
    if (typeof entry !== "object" || entry === null) continue;
    const e = entry as Record<string, unknown>;
    const name = typeof e.name === "string" ? e.name.trim().slice(0, 80) : "";
    if (!name) continue;
    items.push({
      name,
      grams: clamp(e.grams, 1, 2000),
      kcal: clamp(e.kcal, 0, 5000),
      protein_g: clamp(e.protein_g, 0, 500),
      carbs_g: clamp(e.carbs_g, 0, 500),
      fat_g: clamp(e.fat_g, 0, 500),
      confidence: e.confidence === "high" ? "high" : "check_portion",
      food_id: null,
    });
  }
  return items;
}

export interface FoodRow {
  id: string;
  name: string;
  kcal_100g: number;
  protein_100g: number;
  carbs_100g: number;
  fat_100g: number;
}

/** Recomputes an item from our own per-100 g values for the same grams. */
export function withFood(item: ScanItem, food: FoodRow): ScanItem {
  const f = item.grams / 100;
  const r = (n: number) => Math.round(n * f * 10) / 10;
  return {
    ...item,
    name: food.name,
    kcal: r(Number(food.kcal_100g)),
    protein_g: r(Number(food.protein_100g)),
    carbs_g: r(Number(food.carbs_100g)),
    fat_g: r(Number(food.fat_100g)),
    food_id: food.id,
  };
}

/** Escapes LIKE wildcards so a model-chosen name only matches literally. */
export function likeLiteral(name: string): string {
  return name.replace(/[\\%_]/g, (c) => `\\${c}`);
}

/**
 * Thinking level for this model, or null when the model rejects the field.
 * Flash models that support "minimal" should use it: "low" spends thought
 * tokens, and a plate photo then hits the 45s cutoff with no food list.
 * Gemini 2.x rejects thinkingLevel. Pro and Gemini 4 have no "minimal".
 */
export function thinkingLevelFor(model: string): "minimal" | "low" | null {
  if (!/^gemini-[3-9]/.test(model)) return null;
  if (/pro/i.test(model) || model.startsWith("gemini-4")) return "low";
  return "minimal";
}

/** Short error from a non-2xx Gemini body. Never includes the request. */
export function geminiHttpError(status: number, body: string): string {
  let detail = "";
  try {
    const message = JSON.parse(body)?.error?.message;
    if (typeof message === "string") {
      detail = message.replace(/\s+/g, " ").trim().slice(0, 160);
    }
  } catch {
    // Body was not JSON; the status is enough.
  }
  return detail ? `Gemini HTTP ${status}: ${detail}` : `Gemini HTTP ${status}`;
}

/** What the toast should say. The raw Gemini text stays in the function log. */
export function userFacingScanError(message: string): string {
  if (
    message.includes("Gemini HTTP 429") ||
    /quota|resource exhausted/i.test(message)
  ) {
    return "AI scan is over its Gemini quota. Try again later.";
  }
  if (
    message.includes("Gemini HTTP 404") ||
    /not found|is not supported/i.test(message)
  ) {
    return "AI scan's model is not available. The Gemini model name needs updating.";
  }
  if (/timeout|timed out|aborted/i.test(message)) {
    return "That photo took too long to read. Try again.";
  }
  if (message.includes("Gemini HTTP 400")) {
    return "AI scan rejected that request. Try a clearer photo of the plate.";
  }
  return "Couldn't read that photo. Try again.";
}

/**
 * The model's JSON answer. Skips thought parts, and if those are the only
 * text, uses them. Strips a ```json fence so JSON.parse can run.
 */
export function answerJson(data: unknown): unknown {
  const parts = (
    data as { candidates?: { content?: { parts?: { text?: string; thought?: boolean }[] } }[] }
  )?.candidates?.[0]?.content?.parts ?? [];
  const visible = parts.filter((p) => !p.thought).map((p) => p.text ?? "").join("");
  const text = (visible || parts.map((p) => p.text ?? "").join("")).trim()
    .replace(/^```(?:json)?\s*/i, "")
    .replace(/\s*```$/, "")
    .trim();
  if (!text) throw new Error("Gemini returned nothing");
  return JSON.parse(text);
}

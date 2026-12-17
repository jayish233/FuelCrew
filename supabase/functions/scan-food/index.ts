// scan-food: plate photo -> editable list of items. Never logs anything;
// the app shows the review sheet and logs only on the user's button press.
//
// POST JSON { image: <base64>, mime: "image/jpeg" } with the user's JWT.
// 200 { items: ScanItem[], scans_left } | 401 | 400 | 413 | 429 | 502
import { createClient, type SupabaseClient } from "jsr:@supabase/supabase-js@2";
import {
  answerJson,
  cleanItems,
  type FoodRow,
  geminiHttpError,
  likeLiteral,
  PROMPT,
  SCAN_SCHEMA,
  type ScanItem,
  thinkingLevelFor,
  userFacingScanError,
  withFood,
} from "./scan.ts";

function thinkingConfig(model: string): { thinkingConfig: { thinkingLevel: string } } | Record<string, never> {
  const level = thinkingLevelFor(model);
  return level ? { thinkingConfig: { thinkingLevel: level } } : {};
}

const DAILY_LIMIT = 30;
const MAX_IMAGE_BYTES = 4 * 1024 * 1024;
const MIME_TYPES = ["image/jpeg", "image/png", "image/webp", "image/heic"];

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "Use POST" }, 405);

  const url = Deno.env.get("SUPABASE_URL")!;
  const userClient = createClient(url, Deno.env.get("SUPABASE_ANON_KEY")!, {
    global: { headers: { Authorization: req.headers.get("Authorization") ?? "" } },
    auth: { persistSession: false },
  });
  const { data: { user } } = await userClient.auth.getUser();
  if (!user) return json({ error: "Sign in to scan food" }, 401);

  let body: { image?: unknown; mime?: unknown };
  try {
    body = await req.json();
  } catch {
    return json({ error: "Send the photo as JSON" }, 400);
  }
  const image = typeof body.image === "string" ? body.image : "";
  const mime = typeof body.mime === "string" && MIME_TYPES.includes(body.mime)
    ? body.mime
    : null;
  if (!image || !mime) return json({ error: "Missing photo" }, 400);
  if ((image.length * 3) / 4 > MAX_IMAGE_BYTES) {
    return json({ error: "Photo is too large" }, 413);
  }

  const model = Deno.env.get("GEMINI_MODEL");
  const key = Deno.env.get("GEMINI_API_KEY");
  if (!model || !key) return json({ error: "AI scan is not set up yet" }, 500);

  // Service role: only this function may move the counter (see migration).
  const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
    auth: { persistSession: false },
  });
  const { data: used, error: limitError } = await admin.rpc("take_scan", {
    p_user: user.id,
    p_limit: DAILY_LIMIT,
  });
  if (limitError) return json({ error: "Could not check your scan limit" }, 500);
  if (used === null) {
    return json(
      { error: `You've used today's ${DAILY_LIMIT} scans. Try again tomorrow.` },
      429,
    );
  }

  try {
    const items = await askGemini(model, key, image, mime);
    const matched = await Promise.all(items.map((i) => matchFood(userClient, i)));
    return json({ items: matched, scans_left: DAILY_LIMIT - used });
  } catch (e) {
    // A failed model call should not cost the user one of their scans.
    await admin.rpc("refund_scan", { p_user: user.id });
    const message = e instanceof Error ? e.message : "Gemini failed";
    console.error("scan-food: Gemini call failed:", message);
    const error = userFacingScanError(message);
    const status = error.includes("quota") ? 503 : 502;
    return json({ error }, status);
  }
});

async function askGemini(
  model: string,
  key: string,
  image: string,
  mime: string,
): Promise<ScanItem[]> {
  const res = await fetch(
    `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`,
    {
      method: "POST",
      headers: { "x-goog-api-key": key, "Content-Type": "application/json" },
      body: JSON.stringify({
        contents: [{
          parts: [{ text: PROMPT }, { inline_data: { mime_type: mime, data: image } }],
        }],
        generationConfig: {
          responseMimeType: "application/json",
          responseSchema: SCAN_SCHEMA,
          temperature: 0.2,
          // Flash defaults used to think for 12–35s and miss the cutoff.
          // "minimal" is the level meant for structured JSON. Gemini 2 gets none.
          ...thinkingConfig(model),
        },
      }),
      signal: AbortSignal.timeout(45_000),
    },
  );
  if (!res.ok) throw new Error(geminiHttpError(res.status, await res.text()));
  return cleanItems(answerJson(await res.json()));
}

/** Uses our own per-100 g values when a food with the same name exists. */
async function matchFood(db: SupabaseClient, item: ScanItem): Promise<ScanItem> {
  const { data } = await db
    .from("foods")
    .select("id, name, kcal_100g, protein_100g, carbs_100g, fat_100g")
    .ilike("name", likeLiteral(item.name))
    .limit(1)
    .maybeSingle<FoodRow>();
  return data ? withFood(item, data) : item;
}

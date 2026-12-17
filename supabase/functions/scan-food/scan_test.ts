import { assertEquals } from "jsr:@std/assert@1";
import { cleanItems, likeLiteral, MAX_ITEMS, thinkingLevelFor, geminiHttpError, userFacingScanError, answerJson, withFood } from "./scan.ts";

Deno.test("cleanItems keeps sane items from {items: [...]}", () => {
  const items = cleanItems({
    items: [{
      name: "  Dal tadka ",
      grams: 180,
      kcal: 210,
      protein_g: 11,
      carbs_g: 27,
      fat_g: 6,
      confidence: "high",
    }],
  });
  assertEquals(items, [{
    name: "Dal tadka",
    grams: 180,
    kcal: 210,
    protein_g: 11,
    carbs_g: 27,
    fat_g: 6,
    confidence: "high",
    food_id: null,
  }]);
});

Deno.test("cleanItems drops nameless entries and clamps bad numbers", () => {
  const items = cleanItems([
    { name: "", grams: 100 },
    null,
    "roti",
    { name: "Rice", grams: -5, kcal: "abc", protein_g: 1e9, confidence: "low" },
  ]);
  assertEquals(items.length, 1);
  assertEquals(items[0].grams, 1);
  assertEquals(items[0].kcal, 0);
  assertEquals(items[0].protein_g, 500);
  assertEquals(items[0].confidence, "check_portion");
});

Deno.test("cleanItems caps the list and tolerates garbage", () => {
  const many = Array.from({ length: 40 }, (_, i) => ({ name: `Item ${i}` }));
  assertEquals(cleanItems(many).length, MAX_ITEMS);
  assertEquals(cleanItems("nope"), []);
  assertEquals(cleanItems({}), []);
});

Deno.test("withFood recomputes from per-100 g values for the same grams", () => {
  const [item] = cleanItems([{ name: "dal tadka", grams: 150, kcal: 999 }]);
  const matched = withFood(item, {
    id: "food-1",
    name: "Dal tadka",
    kcal_100g: 116,
    protein_100g: 6,
    carbs_100g: 15,
    fat_100g: 3.5,
  });
  assertEquals(matched.name, "Dal tadka");
  assertEquals(matched.kcal, 174);
  assertEquals(matched.fat_g, 5.3);
  assertEquals(matched.food_id, "food-1");
});

Deno.test("likeLiteral escapes wildcards", () => {
  assertEquals(likeLiteral("100%_juice"), "100\\%\\_juice");
});

Deno.test("thinking level stays minimal on flash and off on Gemini 2", () => {
  assertEquals(thinkingLevelFor("gemini-3.5-flash-lite"), "minimal");
  assertEquals(thinkingLevelFor("gemini-3.5-flash"), "minimal");
  assertEquals(thinkingLevelFor("gemini-3.1-pro"), "low");
  assertEquals(thinkingLevelFor("gemini-2.5-flash"), null);
});

Deno.test("gemini errors become a toast, and the answer ignores thoughts", () => {
  assertEquals(
    userFacingScanError(geminiHttpError(429, '{"error":{"message":"Quota exceeded"}}')),
    "AI scan is over its Gemini quota. Try again later.",
  );
  assertEquals(
    userFacingScanError("The operation was aborted due to timeout"),
    "That photo took too long to read. Try again.",
  );
  assertEquals(
    answerJson({
      candidates: [{
        content: {
          parts: [
            { thought: true, text: "counting rotis" },
            { text: "```json\n{\"items\":[{\"name\":\"Roti\"}]}\n```" },
          ],
        },
      }],
    }),
    { items: [{ name: "Roti" }] },
  );
});

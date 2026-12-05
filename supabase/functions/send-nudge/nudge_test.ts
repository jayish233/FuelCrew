import { assert, assertEquals } from "jsr:@std/assert@1";
import {
  istHour,
  isUuid,
  nudgeText,
  parseServiceAccount,
  signJwt,
} from "./nudge.ts";

Deno.test("isUuid", () => {
  assert(isUuid("8f14e45f-ceea-467a-9575-1b1e4f0e9c2a"));
  assert(!isUuid("not-a-uuid"));
  assert(!isUuid(42));
  assert(!isUuid(undefined));
});

Deno.test("istHour is India time", () => {
  assertEquals(istHour(new Date("2026-12-04T00:00:00Z")), 5); // 05:30 IST
  assertEquals(istHour(new Date("2026-12-04T18:45:00Z")), 0); // 00:15 IST next day
});

Deno.test("nudgeText names the meal that is due", () => {
  assertEquals(nudgeText("Riya", 8), {
    title: "Riya nudged you",
    body: "Log your breakfast 👀",
  });
  assertEquals(nudgeText("Riya", 13).body, "Log your lunch 👀");
  assertEquals(nudgeText("Riya", 20).body, "Log your dinner 👀");
  assertEquals(nudgeText("  ", 13).title, "A crewmate nudged you");
});

Deno.test("parseServiceAccount needs the three fields", () => {
  assertEquals(parseServiceAccount(undefined), null);
  assertEquals(parseServiceAccount("{oops"), null);
  assertEquals(parseServiceAccount('{"project_id":"p"}'), null);
  const sa = parseServiceAccount(
    '{"project_id":"p","client_email":"e","private_key":"k","extra":1}',
  );
  assertEquals(sa?.project_id, "p");
});

Deno.test("signJwt makes an RS256 token the public key verifies", async () => {
  const pair = await crypto.subtle.generateKey(
    {
      name: "RSASSA-PKCS1-v1_5",
      modulusLength: 2048,
      publicExponent: new Uint8Array([1, 0, 1]),
      hash: "SHA-256",
    },
    true,
    ["sign", "verify"],
  );
  const der = new Uint8Array(
    await crypto.subtle.exportKey("pkcs8", pair.privateKey),
  );
  const b64 = btoa(String.fromCharCode(...der)).match(/.{1,64}/g)!.join("\n");
  const pem =
    `-----BEGIN PRIVATE KEY-----\n${b64}\n-----END PRIVATE KEY-----\n`;

  const jwt = await signJwt({ iss: "svc@example.com", exp: 1 }, pem);
  const [head, body, sig] = jwt.split(".");
  const fromB64url = (s: string) =>
    new Uint8Array(
      Array.from(
        atob(
          s.replace(/-/g, "+").replace(/_/g, "/").padEnd(
            Math.ceil(s.length / 4) * 4,
            "=",
          ),
        ),
        (c) => c.charCodeAt(0),
      ),
    );
  assertEquals(JSON.parse(new TextDecoder().decode(fromB64url(head))), {
    alg: "RS256",
    typ: "JWT",
  });
  assertEquals(
    JSON.parse(new TextDecoder().decode(fromB64url(body))).iss,
    "svc@example.com",
  );
  assert(
    await crypto.subtle.verify(
      "RSASSA-PKCS1-v1_5",
      pair.publicKey,
      fromB64url(sig),
      new TextEncoder().encode(`${head}.${body}`),
    ),
  );
});

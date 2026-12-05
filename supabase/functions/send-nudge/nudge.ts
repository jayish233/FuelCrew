// Pure helpers for send-nudge (tested in nudge_test.ts).

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export const isUuid = (value: unknown): value is string =>
  typeof value === "string" && UUID.test(value);

/** Hour of day (0–23) in India, where the crew lives. */
export function istHour(at: Date): number {
  return Number(
    new Intl.DateTimeFormat("en-GB", {
      hour: "2-digit",
      hourCycle: "h23",
      timeZone: "Asia/Kolkata",
    }).format(at),
  );
}

/** Push copy: names the meal that is due at that hour (PRD: "Log your lunch 👀"). */
export function nudgeText(sender: string, hour: number) {
  const meal = hour < 11 ? "breakfast" : hour < 17 ? "lunch" : "dinner";
  const name = sender.trim() || "A crewmate";
  return { title: `${name} nudged you`, body: `Log your ${meal} 👀` };
}

export type ServiceAccount = {
  project_id: string;
  client_email: string;
  private_key: string;
};

/** Parses FCM_SERVICE_ACCOUNT; null when unset or missing a field. */
export function parseServiceAccount(
  raw: string | undefined,
): ServiceAccount | null {
  if (!raw) return null;
  try {
    const sa = JSON.parse(raw);
    return typeof sa?.project_id === "string" &&
        typeof sa?.client_email === "string" &&
        typeof sa?.private_key === "string"
      ? sa
      : null;
  } catch {
    return null;
  }
}

const b64url = (bytes: Uint8Array) =>
  btoa(String.fromCharCode(...bytes)).replace(/\+/g, "-").replace(/\//g, "_")
    .replace(/=+$/, "");

const text = (s: string) => new TextEncoder().encode(s);

function pemToDer(pem: string): Uint8Array<ArrayBuffer> {
  const body = pem.replace(/-----[^-]+-----/g, "").replace(/\s+/g, "");
  return new Uint8Array(Array.from(atob(body), (c) => c.charCodeAt(0)));
}

/** RS256 JWT for Google's OAuth token endpoint (service-account flow). */
export async function signJwt(
  claims: Record<string, unknown>,
  privateKeyPem: string,
): Promise<string> {
  const key = await crypto.subtle.importKey(
    "pkcs8",
    pemToDer(privateKeyPem),
    { name: "RSASSA-PKCS1-v1_5", hash: "SHA-256" },
    false,
    ["sign"],
  );
  const head = b64url(text(JSON.stringify({ alg: "RS256", typ: "JWT" })));
  const body = b64url(text(JSON.stringify(claims)));
  const sig = await crypto.subtle.sign(
    "RSASSA-PKCS1-v1_5",
    key,
    text(`${head}.${body}`),
  );
  return `${head}.${body}.${b64url(new Uint8Array(sig))}`;
}

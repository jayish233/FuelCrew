// send-nudge: one nudge per friend per day, then an FCM push when possible.
//
// POST JSON { to: <crewmate user id> } with the user's JWT.
// 200 { delivered } | 400 | 401 | 403 | 429 | 500
// The limit lives in the database (send_nudge(), unique per day), so it holds
// even if this function is retried. A failed push keeps the nudge: it still
// shows in the crew feed.
import { createClient } from "jsr:@supabase/supabase-js@2";
import {
  istHour,
  isUuid,
  nudgeText,
  parseServiceAccount,
  type ServiceAccount,
  signJwt,
} from "./nudge.ts";

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { "Content-Type": "application/json" },
  });

// send_nudge() raises PT<status> codes; anything else is a server fault.
const STATUS: Record<string, number> = {
  PT400: 400,
  PT401: 401,
  PT403: 403,
  PT429: 429,
};

Deno.serve(async (req) => {
  if (req.method !== "POST") return json({ error: "Use POST" }, 405);

  const url = Deno.env.get("SUPABASE_URL")!;
  const userClient = createClient(url, Deno.env.get("SUPABASE_ANON_KEY")!, {
    global: {
      headers: { Authorization: req.headers.get("Authorization") ?? "" },
    },
    auth: { persistSession: false },
  });
  const { data: { user } } = await userClient.auth.getUser();
  if (!user) return json({ error: "Sign in to nudge your crew" }, 401);

  let to: unknown;
  try {
    to = (await req.json())?.to;
  } catch {
    return json({ error: "Send the crewmate as JSON" }, 400);
  }
  if (!isUuid(to)) return json({ error: "Missing crewmate" }, 400);

  // As the caller, so the crewmate check and the daily limit use auth.uid().
  const { error } = await userClient.rpc("send_nudge", { p_to: to });
  if (error) {
    const status = STATUS[error.code ?? ""];
    if (!status) console.error("send-nudge: send_nudge failed:", error.message);
    return json(
      { error: status ? error.message : "Could not send the nudge" },
      status ?? 500,
    );
  }

  const sa = parseServiceAccount(Deno.env.get("FCM_SERVICE_ACCOUNT"));
  if (!sa) return json({ delivered: false }); // push not set up yet (Step 13)

  const admin = createClient(url, Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!, {
    auth: { persistSession: false },
  });
  const { data: people } = await admin
    .from("profiles")
    .select("id, display_name, fcm_token")
    .in("id", [user.id, to]);
  const sender = people?.find((p) => p.id === user.id)?.display_name ?? "";
  const token = people?.find((p) => p.id === to)?.fcm_token;
  if (!token) return json({ delivered: false });

  try {
    await sendPush(sa, token, nudgeText(sender, istHour(new Date())));
    return json({ delivered: true });
  } catch (e) {
    console.error("send-nudge: FCM failed:", (e as Error).message);
    return json({ delivered: false });
  }
});

async function sendPush(
  sa: ServiceAccount,
  token: string,
  notification: { title: string; body: string },
) {
  const now = Math.floor(Date.now() / 1000);
  const assertion = await signJwt({
    iss: sa.client_email,
    scope: "https://www.googleapis.com/auth/firebase.messaging",
    aud: "https://oauth2.googleapis.com/token",
    iat: now,
    exp: now + 3600,
  }, sa.private_key);
  // shortcut: a fresh OAuth token per nudge; cache it if nudges get frequent.
  const auth = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion,
    }),
    signal: AbortSignal.timeout(10_000),
  });
  if (!auth.ok) throw new Error(`OAuth HTTP ${auth.status}`);
  const { access_token } = await auth.json();

  const res = await fetch(
    `https://fcm.googleapis.com/v1/projects/${sa.project_id}/messages:send`,
    {
      method: "POST",
      headers: {
        Authorization: `Bearer ${access_token}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({ message: { token, notification } }),
      signal: AbortSignal.timeout(10_000),
    },
  );
  if (!res.ok) throw new Error(`FCM HTTP ${res.status}`);
}

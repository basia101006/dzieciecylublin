import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const RESEND_ENDPOINT = "https://api.resend.com/emails";
const DEFAULT_FROM = "Dziecięcy Lublin <onboarding@resend.dev>";

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

function json(body: unknown, status: number): Response {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

function welcomeHtml(): string {
  return `
    <div style="font-family: Arial, sans-serif; line-height: 1.5; color: #1f2933;">
      <h1 style="font-size: 22px;">Witaj w Dziecięcy Lublin!</h1>
      <p>Cieszymy się, że dołączasz do lokalnej społeczności Mam z Lublina.</p>
      <p>
        Znajdziesz tu rzeczy dla dzieci i domu od osób z Twojej dzielnicy —
        bez wysyłki i kurierów. Wystawiaj, obserwuj i rezerwuj w kilka sekund.
      </p>
      <p>Powodzenia w pierwszych znaleziskach!</p>
      <p>Zespół Dziecięcy Lublin</p>
    </div>
  `.trim();
}

function welcomeText(): string {
  return [
    "Witaj w Dziecięcy Lublin!",
    "",
    "Cieszymy się, że dołączasz do lokalnej społeczności Mam z Lublina.",
    "",
    "Znajdziesz tu rzeczy dla dzieci i domu od osób z Twojej dzielnicy —",
    "bez wysyłki i kurierów. Wystawiaj, obserwuj i rezerwuj w kilka sekund.",
    "",
    "Powodzenia w pierwszych znaleziskach!",
    "Zespół Dziecięcy Lublin",
  ].join("\n");
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  if (req.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }

  const authHeader = req.headers.get("Authorization");
  if (!authHeader) {
    return json({ error: "unauthorized" }, 401);
  }

  const supabaseUrl = Deno.env.get("SUPABASE_URL");
  const anonKey = Deno.env.get("SUPABASE_ANON_KEY");
  const resendKey = Deno.env.get("RESEND_API_KEY");
  if (!supabaseUrl || !anonKey) {
    console.error("send-welcome-email: missing Supabase runtime env");
    return json({ error: "email_not_configured" }, 503);
  }
  if (!resendKey) {
    console.error("send-welcome-email: RESEND_API_KEY is not set");
    return json({ error: "email_not_configured" }, 503);
  }

  const userResponse = await fetch(`${supabaseUrl}/auth/v1/user`, {
    headers: { Authorization: authHeader, apikey: anonKey },
  });
  if (!userResponse.ok) {
    return json({ error: "unauthorized" }, 401);
  }

  const user = await userResponse.json();
  // Guests have no address yet; the welcome mail only targets fresh
  // e-mail/password accounts.
  if (!user?.email || user.is_anonymous === true) {
    return json({ error: "email_missing" }, 422);
  }

  const from = Deno.env.get("WELCOME_FROM_EMAIL") ?? DEFAULT_FROM;
  const resendResponse = await fetch(RESEND_ENDPOINT, {
    method: "POST",
    headers: {
      Authorization: `Bearer ${resendKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify({
      from,
      to: [user.email],
      subject: "Witaj w Dziecięcy Lublin!",
      html: welcomeHtml(),
      text: welcomeText(),
    }),
  });

  if (!resendResponse.ok) {
    const details = await resendResponse.text();
    console.error(
      `send-welcome-email: Resend failed status=${resendResponse.status} ${details}`,
    );
    return json({ error: "email_failed" }, 502);
  }

  return json({ sent: true }, 200);
});

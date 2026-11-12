import { createClient } from 'npm:@supabase/supabase-js@2';

// Sends a Resend e-mail to the other participant of a conversation.
//
// Deploy with verify_jwt=false (same reason as delete-account: projects using
// asymmetric signing keys can fail the legacy edge verifier) and validate the
// bearer token explicitly below.
//
// Required secrets:
//   RESEND_API_KEY
//   RESEND_FROM_EMAIL   e.g. "Dzieciecy Lublin <no-reply@example.com>"
// Optional:
//   DZIECIECYLUBLIN_APP_URL  used as the CTA link (defaults to https://example.com)

const supabaseUrl = Deno.env.get('SUPABASE_URL') ?? '';
const supabaseAnonKey = Deno.env.get('SUPABASE_ANON_KEY') ?? '';
const supabaseServiceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? '';
const resendApiKey = Deno.env.get('RESEND_API_KEY') ?? '';
const resendFromEmail = Deno.env.get('RESEND_FROM_EMAIL') ?? '';
const appUrl = Deno.env.get('DZIECIECYLUBLIN_APP_URL') ?? 'https://example.com';

if (!supabaseUrl || !supabaseAnonKey || !supabaseServiceRoleKey) {
  throw new Error(
    'Missing required env vars: SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_ROLE_KEY',
  );
}

const json = (status: number, body: Record<string, unknown>) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json' },
  });

const escapeHtml = (value: string) =>
  value
    .replaceAll('&', '&amp;')
    .replaceAll('<', '&lt;')
    .replaceAll('>', '&gt;')
    .replaceAll('"', '&quot;')
    .replaceAll("'", '&#39;');

Deno.serve(async (request: Request) => {
  if (request.method !== 'POST') {
    return json(405, { error: 'method_not_allowed' });
  }

  if (!resendApiKey || !resendFromEmail) {
    console.error('RESEND_API_KEY or RESEND_FROM_EMAIL is missing');
    return json(500, { error: 'email_not_configured' });
  }

  const authorization = request.headers.get('Authorization') ?? '';
  const token = authorization.startsWith('Bearer ')
    ? authorization.replace('Bearer ', '').trim()
    : '';
  if (!token) {
    return json(401, { error: 'missing_bearer_token' });
  }

  const userClient = createClient(supabaseUrl, supabaseAnonKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: userData, error: userError } = await userClient.auth.getUser(
    token,
  );
  if (userError || !userData.user) {
    return json(401, { error: 'invalid_user_token' });
  }

  let payload: { conversationId?: string };
  try {
    payload = await request.json();
  } catch {
    return json(400, { error: 'invalid_json' });
  }

  const conversationId = payload.conversationId?.trim();
  if (!conversationId) {
    return json(400, { error: 'missing_conversation_id' });
  }

  const adminClient = createClient(supabaseUrl, supabaseServiceRoleKey, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  const { data: conversation, error: conversationError } = await adminClient
    .from('dzieciecylublin__conversations')
    .select('buyer_id, seller_id, listing_title')
    .eq('id', conversationId)
    .maybeSingle();
  if (conversationError) {
    console.error('conversation lookup failed', conversationError);
    return json(500, { error: 'conversation_lookup_failed' });
  }
  if (!conversation) {
    return json(404, { error: 'conversation_not_found' });
  }

  const senderId = userData.user.id;
  const isBuyer = conversation.buyer_id === senderId;
  const isSeller = conversation.seller_id === senderId;
  if (!isBuyer && !isSeller) {
    return json(403, { error: 'not_a_participant' });
  }

  const recipientId = isBuyer ? conversation.seller_id : conversation.buyer_id;
  if (!recipientId) {
    return json(422, { error: 'recipient_missing' });
  }

  const { data: preferences } = await adminClient
    .from('dzieciecylublin__notification_preferences')
    .select('messages_channel')
    .eq('user_id', recipientId)
    .maybeSingle();
  const channel = preferences?.messages_channel ?? 'inApp';
  if (channel !== 'email' && channel !== 'both') {
    return json(200, { ok: true, skipped: 'channel_disabled' });
  }

  const { data: recipient, error: recipientError } =
    await adminClient.auth.admin.getUserById(recipientId);
  const recipientEmail = recipient?.user?.email ?? '';
  if (recipientError || !recipientEmail) {
    return json(200, { ok: true, skipped: 'recipient_without_email' });
  }

  const listingTitle = conversation.listing_title?.trim() || 'Twoje ogłoszenie';
  const subject = `Nowa wiadomość: ${listingTitle}`;
  const html = `
    <div style="font-family: sans-serif; line-height: 1.5;">
      <h2>Masz nową wiadomość</h2>
      <p>Ktoś napisał w sprawie: <strong>${escapeHtml(listingTitle)}</strong>.</p>
      <p><a href="${escapeHtml(appUrl)}">Otwórz Dziecięcy Lublin</a></p>
    </div>
  `;

  const response = await fetch('https://api.resend.com/emails', {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${resendApiKey}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({
      from: resendFromEmail,
      to: [recipientEmail],
      subject,
      html,
    }),
  });

  if (!response.ok) {
    console.error('resend failed', await response.text());
    return json(502, { error: 'email_send_failed' });
  }

  return json(200, { ok: true });
});

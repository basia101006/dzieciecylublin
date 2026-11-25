import "jsr:@supabase/functions-js/edge-runtime.d.ts";

const CATEGORY_LABELS: Record<string, string> = {
  schoolSupplies: "Artykuły szkolne",
  pregnancy: "Ciąża",
  carSeats: "Foteliki samochodowe",
  furniture: "Pokój dziecka",
  jewelry: "Biżuteria",
  celebrations: "Uroczystości",
  fashionAccessories: "Dodatki",
  keepsakes: "Pamiątki",
  carnival: "Bale karnawałowe",
  boysClothes: "Ubranka dla chłopców",
  girlsClothes: "Ubranka dla dziewczynek",
  strollers: "Wózki dziecięce",
  toys: "Zabawki",
  bikes: "Rowery i pojazdy",
  books: "Książeczki",
  healthSafety: "Bezpieczeństwo i zdrowie",
  therapy: "Akcesoria terapeutyczne",
  babyAccessories: "Akcesoria dziecięce",
  games: "Gry i zabawy",
  shoes: "Obuwie",
  bath: "Kąpiel i higiena",
  pottyTraining: "Odpieluchowanie",
  diapering: "Przewijanie",
  feeding: "Karmienie",
  sleep: "Sen",
  decorations: "Dekoracje",
  other: "Pozostałe",
};

const MODE_HINTS: Record<string, string> = {
  sell: "Ogłoszenie sprzedaży. Nie podawaj ceny — jest osobnym polem.",
  give: "Ogłoszenie „oddam za darmo”. Nie wspominaj o cenie ani sprzedaży.",
  buy: "Ogłoszenie „kupię/poszukuję”. Pisz z perspektywy osoby szukającej.",
};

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

function buildPrompt(
  title: string,
  mode: string,
  subcategories: Record<string, string[]>,
): string {
  const categories = Object.entries(CATEGORY_LABELS)
    .map(([slug, label]) => {
      const paths = subcategories[slug] ?? [];
      return paths.length === 0
        ? `- ${slug} = ${label}`
        : `- ${slug} = ${label} (podkategorie: ${paths.join(" | ")})`;
    })
    .join("\n");
  return [
    "Jesteś asystentem polskiego marketplace dla mam „Dziecięcy Lublin”.",
    `Tytuł ogłoszenia: "${title}"`,
    MODE_HINTS[mode] ?? MODE_HINTS.sell,
    "",
    "Wybierz dokładnie jedną kategorię z listy (podaj sam slug):",
    categories,
    "",
    "Dla wybranej kategorii wskaż najlepiej pasującą podkategorię z jej listy,",
    "przepisując dokładny tekst (z separatorem „ › ”). Jeśli żadna nie pasuje,",
    "zwróć pusty tekst.",
    "",
    "Napisz opis 2–3 zdania po polsku, maksymalnie 350 znaków.",
    "Zasady opisu:",
    "- opieraj się tylko na tytule, nie wymyślaj marki, rozmiaru ani stanu,",
    "- bez emoji, bez danych kontaktowych, bez ceny,",
    "- neutralny, rzeczowy ton, zachęć do odbioru w Lublinie.",
  ].join("\n");
}

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }
  if (req.method !== "POST") {
    return json({ error: "method_not_allowed" }, 405);
  }

  const apiKey = Deno.env.get("GEMINI_API_KEY");
  if (!apiKey) {
    console.error("suggest-listing: GEMINI_API_KEY is not set");
    return json({ error: "suggestion_not_configured" }, 503);
  }

  let payload: { title?: unknown; mode?: unknown; subcategories?: unknown };
  try {
    payload = await req.json();
  } catch (_error) {
    return json({ error: "invalid_body" }, 400);
  }

  const title = typeof payload.title === "string" ? payload.title.trim() : "";
  const mode = typeof payload.mode === "string" ? payload.mode : "sell";
  if (title.length < 3 || title.length > 160) {
    return json({ error: "invalid_title" }, 422);
  }
  if (!(mode in MODE_HINTS)) {
    return json({ error: "invalid_mode" }, 422);
  }

  // The client owns the taxonomy, so it sends the allowed subcategory paths
  // with each request; anything else is ignored below.
  const subcategories: Record<string, string[]> = {};
  if (payload.subcategories && typeof payload.subcategories === "object") {
    for (const [slug, paths] of Object.entries(payload.subcategories)) {
      if (!(slug in CATEGORY_LABELS) || !Array.isArray(paths)) continue;
      subcategories[slug] = paths.filter(
        (path): path is string => typeof path === "string",
      );
    }
  }

  // Flash 3.7/3.8 currently answer 503/timeouts far too often on the free
  // tier, so 3.6 Flash is the default until capacity stabilises. Owners can
  // override the model via the GEMINI_MODEL secret.
  const model = Deno.env.get("GEMINI_MODEL") ?? "gemini-3.6-flash";

  const requestBody = JSON.stringify({
    contents: [{
      role: "user",
      parts: [{ text: buildPrompt(title, mode, subcategories) }],
    }],
    generationConfig: {
      temperature: 0.4,
      maxOutputTokens: 1024,
      responseMimeType: "application/json",
      responseSchema: {
        type: "OBJECT",
        properties: {
          category: {
            type: "STRING",
            enum: Object.keys(CATEGORY_LABELS),
          },
          subcategory: { type: "STRING" },
          description: { type: "STRING" },
        },
        required: ["category", "description"],
      },
    },
  });

  const endpoint =
    `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent?key=${apiKey}`;
  let geminiResponse: Response | undefined;
  try {
    geminiResponse = await fetch(endpoint, {
      method: "POST",
      headers: { "Content-Type": "application/json" },
      signal: AbortSignal.timeout(30000),
      body: requestBody,
    });
  } catch (error) {
    console.error(`suggest-listing: ${model} request failed: ${error}`);
    return json({ error: "suggestion_failed" }, 502);
  }

  if (geminiResponse.status === 429) {
    return json({ error: "suggestion_rate_limited" }, 429);
  }
  if (!geminiResponse.ok) {
    const details = await geminiResponse.text();
    console.error(
      `suggest-listing: Gemini failed status=${geminiResponse.status} ${details}`,
    );
    return json({ error: "suggestion_failed" }, 502);
  }

  const gemini = await geminiResponse.json();
  const parts = gemini?.candidates?.[0]?.content?.parts ?? [];
  const text = parts.find((part: { text?: unknown; thought?: unknown }) =>
    typeof part?.text === "string" && !part.thought
  )?.text;
  if (typeof text !== "string") {
    console.error(
      `suggest-listing: empty Gemini candidate ${
        JSON.stringify(gemini).slice(0, 1500)
      }`,
    );
    return json({ error: "suggestion_failed" }, 502);
  }

  let suggestion: {
    category?: unknown;
    subcategory?: unknown;
    description?: unknown;
  };
  try {
    suggestion = JSON.parse(text);
  } catch (_error) {
    console.error(`suggest-listing: invalid JSON from model: ${text}`);
    return json({ error: "suggestion_failed" }, 502);
  }

  const category = typeof suggestion.category === "string"
      && suggestion.category in CATEGORY_LABELS
    ? suggestion.category
    : "other";
  const rawSubcategory = typeof suggestion.subcategory === "string"
    ? suggestion.subcategory.trim()
    : "";
  const subcategory = (subcategories[category] ?? []).includes(rawSubcategory)
    ? rawSubcategory
    : "";
  const description = typeof suggestion.description === "string"
    ? suggestion.description.trim().slice(0, 600)
    : "";
  if (!description) {
    return json({ error: "suggestion_failed" }, 502);
  }

  return json({ category, subcategory, description }, 200);
});


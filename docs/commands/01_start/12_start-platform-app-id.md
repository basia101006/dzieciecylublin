# Intro

Twoim zadaniem jako agenta AI jest zrealizowanie poniższych poleceń.

CEL: Dodać aplikację do platformy `12 Apps Challenge`

# Task

W pliku `.env` powinien być zapisany zwalidowany `PLATFORM_API_KEY` do Platformy.

Przed requestem wczytaj pełną treść rootowego pliku `IDEA.md`. Wyślij ją jako string JSON w polu `idea_md`.

Dodaj następujące dane o aplikacji do mojego konta:

```bash
curl -s -X POST https://auedkfdtobshqutwinee.supabase.co/functions/v1/apps-api/user/apps \
  -H "X-API-Key: __PLATFORM_API_KEY__" \
  -H "X-Template-Version: v1.9" \
  -H "Content-Type: application/json" \
  -d '{
    "name": "__APP_DISPLAY_NAME__",
    "description": "__APP_DESCRIPTION__",
    "bundle_id": "__APP_BUNDLE_ID__",
    "table_prefix": "__SUPABASE_TABLE_PREFIX__",
    "template_version": "v1.9",
    "idea_md": "__PEŁNA_TREŚĆ_IDEA_MD_JAKO_STRING_JSON__"
  }'
```

Jeżeli request zakończy się sukcesem i endpoint zwróci response w stylu `{ "id": "..." }`, zapisz ten identyfikator do `.env` jako `APP_PLATFORM_ID=...`.

Po zapisaniu `APP_PLATFORM_ID` zsynchronizuj stage `start` jako `in_progress` przez `PATCH /functions/v1/apps-api/user/apps/:appId/stage`, używając `PLATFORM_API_KEY`, `APP_PLATFORM_ID`, `X-Template-Version: v1.9` i `template_version: "v1.9"`. To jednorazowy wyjątek: na faktycznym starcie `start` nie ma jeszcze app id, więc normalny sync z `STATE.md` jest pomijany.

## FINISH
Poinformuj mnie o rezultatach i zasugeruj mi napisanie `next`. Kolejny krok: `13_start-checklist.md`.

Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/01_start/13_start-checklist.md`.

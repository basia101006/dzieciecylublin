# Stan pracy z kursem

`STATE.md` jest źródłem prawdy o aktualnym etapie kursu.

Aktualizuj go tylko na starcie i końcu etapu. 

## Aktualny stan

- Aktualny etap: `home`
- Ostatni zakończony etap: `start`

## Etapy

| Status | Etap | Plik komendy |
| --- | --- | --- |
| `✅ done` | `start` | `docs/commands/01_start.md` |
| `🟡 in-progress` | `home` | `docs/commands/02_home.md` |
| `⬜ not-started` | `redesign` | `docs/commands/03_redesign.md` |
| `✅ done` | `register_screen` | - |
| `⬜ not-started` | `supabase` | `docs/commands/04_supabase.md` |
| `⬜ not-started` | `plan` | `docs/commands/05_plan.md` |
| `⬜ not-started` | `build` | `docs/commands/06_build.md` |
| `⬜ not-started` | `test` | `docs/commands/07_test.md` |
| `⬜ not-started` | `publish` | `docs/commands/08_publish.md` |
| `⬜ not-started` | `onboarding` | `docs/commands/09_onboarding.md` |
| `⬜ not-started` | `limits` | `docs/commands/10_limits.md` |
| `⬜ not-started` | `revenuecat` | `docs/commands/11_revenuecat.md` |
| `⬜ not-started` | `review` | `docs/commands/12_review.md` |
| `⬜ not-started` | `finalize` | `docs/commands/13_finalize.md` |

## Statusy

- `⬜ not-started`
- `🟡 in-progress`
- `✅ done`

## Synchronizacja platformy

Po zmianie `STATE.md` synchronizuj także status na platformie z kursem `12 Apps Challenge`.

Endpoint: `PATCH /user/apps/${APP_PLATFORM_ID}/stage`. Używaj krótkiej nazwy etapu, np. `start`, `home`, `redesign`.

Mapowanie statusów:

- `🟡 in-progress` -> `in_progress`
- `✅ done` -> `done`
- `⬜ not-started` -> `not_started`

Zmienne `PLATFORM_API_KEY` oraz `APP_PLATFORM_ID` powinny być dostępne w pliku `.env`. W innym przypadku pomiń sync z platformą.

Przykład dla etapu `start` i statusu `in_progress`:

```bash
curl -sS -X PATCH "https://auedkfdtobshqutwinee.supabase.co/functions/v1/apps-api/user/apps/${APP_PLATFORM_ID}/stage" \
  -H "X-API-Key: ${PLATFORM_API_KEY}" \
  -H "X-Template-Version: v1.9" \
  -H "Content-Type: application/json" \
  -d '{"stage":"start","status":"in_progress","template_version":"v1.9"}'
```

Jeśli sync się nie uda, zgłoś to krótko i kontynuuj lokalnie.
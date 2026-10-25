# Stan pracy z kursem

STATE.md jest źródłem prawdy o aktualnym etapie kursu.

Aktualizuj go tylko na starcie i końcu etapu.

## Aktualny stan

- Aktualny etap: `build`
- Ostatni zakończony etap: `start`

## Etapy

| Status | Etap | Plik komendy |
| --- | --- | --- |
| `done` | `start` | `docs/commands/01_start.md` |
| `in-progress` | `home` | `docs/commands/02_home.md` |
| `not-started` | `redesign` | `docs/commands/03_redesign.md` |
| `done` | `register_screen` | - |
| `not-started` | `supabase` | `docs/commands/04_supabase.md` |
| `not-started` | `plan` | `docs/commands/05_plan.md` |
| `not-started` | `build` | `docs/commands/06_build.md` |
| `not-started` | `test` | `docs/commands/07_test.md` |
| `not-started` | `publish` | `docs/commands/08_publish.md` |
| `not-started` | `onboarding` | `docs/commands/09_onboarding.md` |
| `not-started` | `limits` | `docs/commands/10_limits.md` |
| `not-started` | `revenuecat` | `docs/commands/11_revenuecat.md` |
| `not-started` | `review` | `docs/commands/12_review.md` |
| `not-started` | `finalize` | `docs/commands/13_finalize.md` |

## Statusy

- `done`
- `not-started`
- `in-progress`

## Synchronizacja platformy

Po zmianie `STATE.md` synchronizuj taki sam status na platformie z kursem `12 Apps Challenge`.

Endpoint: `PATCH /user/apps/${APP_PLATFORM_ID}/stage`.
Użyj krótkiej nazwy etapu, np. `start`, `home`, `redesign`.

Mapowanie statusów:

- `in-progress` -> `in_progress`
- `done` -> `done`
- `not-started` -> `not_started`

Jeśli sync nie uda, zgłoś to krótko i kontynuuj lokalnie.

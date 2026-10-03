# Intro

Twoim zadaniem jako agenta AI jest zrealizowanie poniższych poleceń.

CEL: Sprawdzić poprawność wykonanych kroków z `docs/commands/04_supabase/`.

# Task

Sprawdź poprawność wszystkich kroków.

# Checklista

## Krok 1. Uzupełnienie danych Supabase w `.env`

- `.env` istnieje
- `.env` zawiera pole `SUPABASE_PROJECT_ID=`
- `.env` zawiera pole `SUPABASE_ACCOUNT_ACCESS_TOKEN=`
- `.env` zawiera uzupełnione pole `SUPABASE_PROJECT_ID=`
- `.env` zawiera uzupełnione pole `SUPABASE_ACCOUNT_ACCESS_TOKEN=`
- istniejące wartości `PLATFORM_API_KEY` oraz `APP_PLATFORM_ID` nie zostały usunięte ani nadpisane

## Krok 2. Przygotowanie plików MCP dla zakresu tego projektu

- istnieje plik `.mcp.json`
- istnieje plik `opencode.json`
- istnieje plik `.codex/config.toml`
- istnieje plik `.agents/mcp_config.json`
- plik `.mcp.json` posiada wartości `SUPABASE_PROJECT_ID` oraz `SUPABASE_ACCOUNT_ACCESS_TOKEN` z `.env`
- plik `opencode.json` posiada wartości `SUPABASE_PROJECT_ID` oraz `SUPABASE_ACCOUNT_ACCESS_TOKEN` z `.env`
- plik `.codex/config.toml` posiada wartości `SUPABASE_PROJECT_ID` oraz `SUPABASE_ACCOUNT_ACCESS_TOKEN` z `.env`
- plik `.agents/mcp_config.json` posiada wartości `SUPABASE_PROJECT_ID` oraz `SUPABASE_ACCOUNT_ACCESS_TOKEN` z `.env`

## Krok 3. Sprawdzenie połączenia z Supabase MCP

- Jesteś w stanie połączyć się z bazą danych Supabase przez MCP
- MCP zwraca realne wyniki dla projektu, a nie tylko pustą konfigurację

## Krok 4. Audit współdzielonej warstwy Supabase

- wykonano `docs/commands/04_supabase/04_supabase-shared-state-check.md`
- jedyny dozwolony trigger na `auth.users` to `on_auth_user_created`
- `on_auth_user_created` wywołuje `public.handle_new_user`
- nie ma app-specific triggerów na `auth.users`
- `delete-account` ma `verify_jwt=false`
- istniejące tabele aplikacji z FK do `auth.users` mają `ON DELETE CASCADE`
- istniejące app-specific Edge Functions mają jednoznaczną przestrzeń nazw i nie udają shared functions

## Krok 5. Konfiguracja dashboardu autentykacji w Supabase

- W dashboardzie Supabase (Authentication -> Sign In / Providers) ustawiono:
  - Allow manual linking -> ON
  - Allow anonymous sign-ins -> ON
  - Confirm email -> OFF
- W dashboardzie Supabase (Authentication -> Email -> Templates -> Reset Password) ustawiono template resetu hasła jako kod:
  - `<h2>Reset Password</h2>`
  - `<p>Your password reset code:</p>`
  - `<h1>{{ .Token }}</h1>`
  - `<p>Enter this code in the app to reset your password.</p>`

## Krok 6. Przygotowanie pliku `config/api-keys.json`

- plik `config/api-keys.json` istnieje
- plik `config/api-keys.json` posiada wszystkie klucze z `config/api-keys.example.json`

## Krok 7. Wypełnienie pliku `config/api-keys.json`

- plik `config/api-keys.json` posiada uzupełnioną wartość `SUPABASE_URL`
- plik `config/api-keys.json` posiada uzupełnioną wartość `SUPABASE_PUBLISHABLE_KEY`

## Krok 8. Wykonanie konfiguracji tabel współdzielonych Supabase

- istnieje tabela `public.shared_users` i spełnia minimalne wymagania template
- istnieje tabela `public.shared_user_apps` z kolumnami `user_id`, `app_id`, `app_name`, `registered_at`, `last_seen_at`
- obie tabele mają włączony RLS z odpowiednimi policies
- obie tabele mają jawne `GRANT select, insert, update` dla roli `authenticated`

## Krok 9. Wykonanie konfiguracji `Supabase delete account`

- istnieje wdrożona Edge Function `delete-account`
- Edge Function `delete-account` ma `verify_jwt=false`
- `Delete account` ma podpięty prawdziwy flow w aplikacji

# Podsumowanie

Poinformuj mnie o stanie. Jeżeli czegoś brakuje, spróbuj razem ze mną naprawić to za pomocą poleceń dostępnych w `docs/commands/04_supabase/`.

Jeżeli w trakcie tego flow zostały zmienione pliki, upewnij się, że odpowiednie zmiany zostały zapisane w commicie. Pliki z sekretami i pliki objęte `.gitignore` nie powinny trafiać do commita.

Zaktualizuj `STATE.md`: ustaw etap `supabase` jako `✅ done`, ustaw `Ostatni zakończony etap` na `supabase`, ustaw `Aktualny etap` na `plan` i zostaw status etapu `plan` jako `⬜ not-started`.

Jeżeli wszystko jest okej, poinformuj mnie, że etap `supabase` jest zakończony i przechodzimy do etapu `plan`.

Zasugeruj mi otworzenie nowej konwersacji / nowej sesji / nowego chata i wklejenie polecenia:
`Wykonaj: docs/commands/05_plan.md`

Jeśli chcę kontynuować w tej samej rozmowie, niech napiszę `next`.

Jeśli napiszę `next`, dopiero wtedy zapoznaj się z plikiem `docs/commands/05_plan.md` — nie wcześniej!

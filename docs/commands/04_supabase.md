# Etap `supabase`

## Stan workflow

Gdy zaczynasz ten etap, przeczytaj `STATE.md` i zaktualizuj go tak, aby wskazywał:
- `Aktualny etap`: `supabase`
- status etapu `supabase`: `🟡 in-progress`

Aplikacja ma już pomysł, nazwę, identyfikatory i finalny ekran Home. Zanim zaczniemy planować funkcje aplikacji, przygotujemy połączenie z Supabase, konfigurację MCP, shared tables i klucze potrzebne aplikacji.

W tym etapie nie planuj jeszcze funkcji aplikacji i nie twórz app-specific tabel. To jest techniczne przygotowanie Supabase przed etapem `plan`.

Będziesz zaraz przechodził przez kolejne kroki po kolei.

# Kroki tego etapu

1. `01_supabase-env.md` - Uzupełnimy dane Supabase w `.env`.
2. `02_supabase-mcp-setup.md` - Przygotujemy konfigurację MCP dla Supabase.
3. `03_supabase-mcp-check.md` - Sprawdzimy, czy Supabase MCP działa poprawnie.
4. `04_supabase-shared-state-check.md` - Sprawdzimy stan współdzielonej warstwy Supabase.
5. `05_supabase-dashboard.md` - Ustawimy wymagane opcje w dashboardzie Supabase.
6. `06_supabase-api-keys-create.md` - Przygotujemy plik na klucze API aplikacji.
7. `07_supabase-api-keys-fill.md` - Uzupełnimy klucze Supabase dla aplikacji.
8. `08_supabase-shared-users-setup.md` - Przygotujemy współdzielone tabele użytkowników.
9. `09_supabase-delete-account-setup.md` - Przygotujemy obsługę usuwania konta.
10. `10_supabase-checklist.md` - Sprawdzimy, czy etap `supabase` jest gotowy.

# Start

Wykonaj polecenie z pliku `docs/commands/04_supabase/01_supabase-env.md`.

Nie przechodź sam do kolejnych kroków bez mojego polecenia.

# Intro

Twoim zadaniem jako agenta AI jest zrealizowanie poniższych poleceń.

CEL: Wypełnienie pliku `config/api-keys.json`.

# Task

1. Sprawdź, czy istnieje plik `config/api-keys.json`.
2. Sprawdź, czy masz połączenie z Supabase MCP.
3. Ustal `SUPABASE_URL` oraz `SUPABASE_PUBLISHABLE_KEY` przez Supabase MCP.
4. Skorzystaj z istniejącego, wspólnego projektu dla moich wszystkich aplikacji. Jeżeli widzisz więcej niż jeden możliwy projekt i nie wiesz, który jest właściwy, zapytaj mnie, którego masz użyć.
5. Użyj klucza publishable (`sb_publishable_...`), a nie starszego klucza `anon`.
   - Jeżeli projekt ma już klucz publishable, użyj istniejącego.
   - Jeżeli projekt ma tylko legacy `anon`, spróbuj utworzyć klucz publishable przez Supabase MCP.
   - Dopiero gdy MCP nie ma takiej możliwości albo uprawnień, poproś mnie o jednorazowe włączenie klucza w dashboardzie.
6. Wpisz wartości do `config/api-keys.json`.
7. Nie wypisuj kluczy w odpowiedzi, logach ani podsumowaniu.
8. Po uzupełnieniu kluczy przypomnij mi o pełnym restarcie aplikacji. Klucze z `config/api-keys.json` są czytane przez `--dart-define-from-file` przy starcie/buildzie, więc hot reload nie wystarczy. Po restarcie aplikacja automatycznie przełączy się z lokalnych preview data source'ów na prawdziwy Supabase.

## FINISH

Poinformuj mnie o rezultatach i zasugeruj mi napisanie `next`. Kolejny krok: `08_supabase-shared-users-setup.md`.

Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/04_supabase/08_supabase-shared-users-setup.md`.

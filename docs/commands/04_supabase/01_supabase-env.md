# Intro

Twoim zadaniem jako agenta AI jest zrealizowanie poniższych poleceń.

CEL: Uzupełnienie danych Supabase w lokalnym pliku `.env`.

# Task

1. Sprawdź, czy istnieje plik `.env`.
2. Jeżeli `.env` nie istnieje, utwórz go na podstawie `.env.example`.
3. Upewnij się, że `.env` zawiera wszystkie klucze z `.env.example`.
4. Poproś mnie tylko o dwie wartości:
   - `SUPABASE_PROJECT_ID`
   - `SUPABASE_ACCOUNT_ACCESS_TOKEN`
5. Zapisz podane wartości w `.env`.
6. Nie pytaj mnie o `PLATFORM_API_KEY`.
7. Nie zmieniaj istniejących wartości `PLATFORM_API_KEY` ani `APP_PLATFORM_ID`. Jeżeli już są w `.env`, zachowaj je bez zmian. Jeżeli ich nie ma, dodaj puste klucze zgodnie z `.env.example`.
8. Nie wypisuj tokena w odpowiedzi, logach ani podsumowaniu.

## FINISH

Poinformuj mnie, że dane Supabase zostały zapisane w `.env`, bez ujawniania ich wartości.

Zasugeruj mi napisanie `next`. Kolejny krok: `02_supabase-mcp-setup.md`.

Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/04_supabase/02_supabase-mcp-setup.md`.

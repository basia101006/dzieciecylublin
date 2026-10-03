# Intro

Twoim zadaniem jako agenta AI jest zrealizowanie poniższych poleceń.

CEL: Połączyć projekt z platformą `12 Apps Challenge`, zapisać `PLATFORM_API_KEY` lokalnie i rozpoznać, czy pracujesz z nowym czy powracającym uczestnikiem.

# Task

## 1. Poproś o API Key jako pierwszą interakcję po preflight

Na początku tego etapu nie pytaj jeszcze o pomysł, niszę ani nazwę aplikacji.

Pierwsza interakcja z osobą tworzącą aplikację po automatycznym preflight ma być prośbą o API Key z platformy:

```text
Cześć! Zaczynamy od połączenia tego projektu z platformą 12 Apps Challenge.

Wklej proszę swój API Key z profilu na platformie.
```

## 2. Zwaliduj API Key przez platformę

Endpoint:

```text
GET https://auedkfdtobshqutwinee.supabase.co/functions/v1/apps-api/user
Header: X-API-Key: __PLATFORM_API_KEY__
Header: X-Template-Version: v1.9
```

Przykład:

```bash
curl -s -o /tmp/12apps-user.json -w "%{http_code}\\n" \
  https://auedkfdtobshqutwinee.supabase.co/functions/v1/apps-api/user \
  -H 'X-API-Key: __PLATFORM_API_KEY__' \
  -H 'X-Template-Version: v1.9'
```

Zasady:

- Autoryzacja działa wyłącznie przez header `X-API-Key`.
- Każdy request do `apps-api` z tego template'u wysyła header `X-Template-Version: v1.9`.
- Nie używaj Bearer tokenu, maila, loginu ani hasła.
- Nie zapisuj API Key do `AGENTS.md`, `CLAUDE.md`, `STATE.md`, `IDEA.md` ani żadnego innego pliku śledzonego przez git.
- Nie wypisuj API Key w terminalu, odpowiedzi dla mnie ani komunikatach błędów.

Obsłuż odpowiedzi:

- `200` - API Key jest poprawny. Przejdź dalej.
- `401` - API Key jest błędny albo wygasł. Poproś mnie o ponowne wklejenie aktualnego klucza, waliduj nowo podaną wartość i nie kontynuuj, dopóki walidacja nie zwróci `200`.
- `404` - potraktuj jako możliwy błąd endpointu albo ścieżki. Wykonaj maksymalnie 1 retry z krótką przerwą. Jeśli nadal jest `404`, zatrzymaj flow i powiedz mi, który endpoint zwrócił `404`.
- `5xx` lub timeout - potraktuj jako chwilową niedostępność platformy. Wykonaj maksymalnie 2 retry z krótką przerwą. Jeśli nadal nie ma `200`, zatrzymaj flow i poproś mnie o ponowienie za chwilę.

## 3. Zapisz API Key lokalnie

Dopiero po poprawnej walidacji `200`:

1. Utwórz plik `.env` w głównym katalogu projektu, jeśli jeszcze nie istnieje.
2. Dodaj albo zaktualizuj w nim linię:

   ```text
   PLATFORM_API_KEY=__PLATFORM_API_KEY__
   ```

3. Sprawdź, czy `.env` znajduje się w `.gitignore`.
4. Jeśli `.env` nie jest ignorowany, dodaj linię `.env` do `.gitignore`.

Nie zmieniaj teraz innych kluczy z `.env`. Nie przenoś tutaj konfiguracji Supabase MCP, signing, keystore ani delete-account.

## 4. Pobierz dane uczestnika

Po zapisaniu klucza pobierz dane uczestnika:

```text
GET https://auedkfdtobshqutwinee.supabase.co/functions/v1/apps-api/user
Header: X-API-Key: __PLATFORM_API_KEY__
Header: X-Template-Version: v1.9
```

Z `GET /user` używaj tylko publicznych pól zwracanych przez API, w szczególności:

- `first_name`
- `last_name`
- `agent_interview_about`
- `agent_interview_completed_at`
- `agent_interview_updated_at`

## 5. Ustal, czy uczestnik jest nowy czy powracający

### Wariant A. Nowy uczestnik

Jeśli `agent_interview_about` jest puste, zbyt krótkie albo nie zawiera sensownego opisu autora aplikacji:

1. Przywitaj mnie po imieniu, jeśli `first_name` jest dostępne.
2. Poproś mnie, abym opowiedział coś o sobie: czym się zajmuję, co mnie interesuje, w czym czuję się mocny, co lubię robić, czego nie lubię, jakie mam cele i jakie problemy chciałbym rozwiązywać.
3. Wyjaśnij krótko, że te informacje pomogą w kolejnych krokach wybrać pomysł na aplikację dopasowany do mnie i do konkretnej niszy.
4. Nie przechodź jeszcze do pomysłu na aplikację. Jeśli sam zacznę mówić o pomyśle, powiedz, że wrócimy do tego za chwilę, a teraz kończycie krótki profil autora aplikacji.
5. Na podstawie rozmowy przygotuj `__NOWY_OPIS_UŻYTKOWNIKA__`.
6. Pokaż mi opis do akceptacji i poproś o potwierdzenie słowem `ok` albo o poprawki.
7. Po akceptacji przygotuj aktualny timestamp ISO, np. `2026-05-29T12:34:56.000Z`, i zapisz opis do platformy:

   ```bash
   curl -s -X PATCH https://auedkfdtobshqutwinee.supabase.co/functions/v1/apps-api/user \
     -H 'X-API-Key: __PLATFORM_API_KEY__' \
     -H 'X-Template-Version: v1.9' \
     -H 'Content-Type: application/json' \
     -d '{
       "agent_interview_about": "__NOWY_OPIS_UŻYTKOWNIKA__",
       "agent_interview_completed_at": "__AKTUALNY_ISO_TIMESTAMP__"
     }'
   ```

### Wariant B. Powracający uczestnik

Jeśli `agent_interview_about` wygląda sensownie, traktuj mnie jako powracającego uczestnika nawet wtedy, gdy `agent_interview_completed_at` jest puste.

1. Przywitaj mnie po imieniu, jeśli `first_name` jest dostępne.
2. Streść w jednym zdaniu, co pamiętasz z `agent_interview_about`.
3. Zapytaj, czy ten opis jest nadal aktualny.
4. Jeśli potwierdzę, że opis jest aktualny, a `agent_interview_completed_at` jest puste, napraw timestamp przez `PATCH /user`, wysyłając dotychczasowy `agent_interview_about` i aktualny `agent_interview_completed_at` tak jak w wariancie A.
5. Jeśli coś doprecyzuję lub poprawię, zaktualizuj `agent_interview_about` przez `PATCH /user` tak jak w wariancie A, razem z aktualnym `agent_interview_completed_at`.

## FINISH

Poinformuj mnie, że:

- API Key został zwalidowany,
- `PLATFORM_API_KEY` został zapisany lokalnie w `.env`,
- `.env` jest ignorowany przez git,
- dane uczestnika zostały pobrane,
- profil uczestnika jest gotowy albo zaktualizowany.

Zasugeruj mi napisanie `next`. Kolejny krok: `02_start-learn-idea-template.md`.

Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/01_start/02_start-learn-idea-template.md`.

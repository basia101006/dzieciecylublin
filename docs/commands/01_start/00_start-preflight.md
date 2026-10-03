# Intro

Twoim zadaniem jako agenta AI jest wykonać krótki techniczny preflight przed pierwszą rozmową z osobą tworzącą aplikację.

CEL: Projekt ma mieć podstawowy setup git oraz lokalne pliki `.env` i `config/api-keys.json` przygotowane z plików example, zanim poprosisz o API Key platformy.

# Task

Wykonaj ten preflight automatycznie na początku etapu `start`. Nie proś mnie o `next` pomiędzy tym preflightem a krokiem `01_start-platform-api-key.md`.

## 1. Git

1. Upewnij się, że jesteś w folderze projektu.
2. Upewnij się, że projekt jest repozytorium git:
   - jeśli nie jest, wykonaj `git init`;
   - jeśli już jest, nie resetuj historii ani nie usuwaj istniejących zmian.
3. Jeśli repozytorium nie ma jeszcze żadnego commita, wykonaj pierwszy commit:
   - `git add .`
   - `git commit -m "Initial commit"`

Jeżeli nie masz uprawnień do któregoś kroku, poproś mnie o wykonanie go samodzielnie, podając dokładne instrukcje co wpisać i gdzie. Zakładaj, że jestem osobą nietechniczną.

## 2. Przygotuj `.env`

1. Sprawdź istnienie pliku `.env` w głównym katalogu projektu.
2. Jeżeli `.env` nie istnieje, utwórz go na podstawie `.env.example`.
3. Jeżeli `.env` istnieje, upewnij się, że posiada wszystkie klucze z `.env.example`, zachowując istniejące wartości pozostałych kluczy.
4. Nie pytaj teraz o `PLATFORM_API_KEY`. Upewnij się tylko, że pole `PLATFORM_API_KEY=` istnieje i jest puste, bo następny krok poprosi o API Key i zapisze go dopiero po poprawnej walidacji `200`.
5. Upewnij się, że pole `APP_PLATFORM_ID=` istnieje i jest puste. Będzie uzupełnione w późniejszym kroku startu.

## 3. Przygotuj `config/api-keys.json`

1. Sprawdź istnienie pliku `config/api-keys.json`.
2. Jeżeli `config/api-keys.json` nie istnieje, utwórz go na podstawie `config/api-keys.example.json`.
3. Jeżeli `config/api-keys.json` istnieje, upewnij się, że posiada wszystkie klucze z `config/api-keys.example.json`, zachowując istniejące wartości pozostałych kluczy.
4. Nie uzupełniaj teraz wartości Supabase ani RevenueCat. Na tym etapie plik ma istnieć z pustymi wartościami, żeby uruchamianie aplikacji przez `.vscode/launch.json` i `--dart-define-from-file=config/api-keys.json` działało od początku.

Nie przenoś tutaj konfiguracji Supabase MCP, signing, keystore ani delete-account.

## FINISH

Poinformuj mnie krótko, tylko jeśli preflight wymagał mojej interwencji albo coś się nie udało.

Jeśli preflight zakończył się poprawnie, od razu przejdź do `docs/commands/01_start/01_start-platform-api-key.md` i poproś mnie o API Key z platformy.

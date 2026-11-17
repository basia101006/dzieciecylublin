# ZADANIE: 01_test_manual

## CEL
Testuję gotową aplikację manualnie według najważniejszych scenariuszy przed publikacją.

## SCENARIUSZE TESTOWE

1. **Pierwsze uruchomienie i gość** — przejdź onboarding, sprawdź Welcome z dwiema akcjami i wejdź jako gość. Na Home potwierdź trzy tryby (Sprzedam, Oddam, Kupię), brak rejestracji na ekranie logowania oraz pełny dostęp gościa. Błąd sieci przy tworzeniu sesji ma być inline na Welcome z retry.

2. **Logowanie istniejącego konta** — zaloguj się poprawnie, sprawdź wejście do Home, wyloguj się i zaloguj ponownie. Błędne hasło ma pozostać na ekranie jako błąd inline. Sprawdź, że logowanie nie oferuje rejestracji ani wejścia jako gość.

3. **Feed i wyszukiwanie** — w każdym trybie sprawdź listę, wyszukiwanie, filtr kategorii i dzielnicy, sortowanie oraz przełącznik widoku. Sprawdź empty state, błąd ładowania z retry, zapis wyszukiwania i obserwowanie ogłoszenia. Potwierdź brak odległości i sortowania „najbliżej”.

4. **Dodawanie i edycja ogłoszenia** — dodaj ogłoszenie z wymaganymi polami i zdjęciami, sprawdź walidację, blokadę zapisu, sukces i pojawienie się ogłoszenia w feedzie. Spróbuj wyjść z niezapisanymi zmianami, a następnie edytuj ogłoszenie i usuń istniejące zdjęcie.

5. **Moje ogłoszenia i arkusze** — sprawdź zakładki aktywnych, zakończonych i zarezerwowanych ogłoszeń, empty state oraz akcje zakończenia i usunięcia. Otwórz obserwowane, rezerwacje i zapisane wyszukiwania; sprawdź usuwanie i komunikaty błędów przy niepustych listach.

6. **Szczegóły ogłoszenia i kontakt** — sprawdź zdjęcia, cenę/za darmo, dzielnicę i opis. Użyj czatu, telefonu i SMS, zarezerwuj ogłoszenie, dodaj do obserwowanych i zgłoś treść. Błędy akcji mają być widoczne inline, bez zamykania szczegółów.

7. **Czat i załączniki** — otwórz rozmowę z ogłoszenia i z listy czatu, wyślij tekst i zdjęcie oraz sprawdź aktualizację u drugiego użytkownika bez ręcznego odświeżania. Załącznik musi działać przez prywatny bucket i podpisany URL. Sprawdź inline błąd wysyłki/uploadu, blokowanie, zgłoszenie, archiwizację i usunięcie rozmowy.

8. **Powiadomienia i ustawienia** — wywołaj powiadomienie wiadomością lub obserwowanym ogłoszeniem, sprawdź badge, oznaczenie jako przeczytane i „oznacz wszystkie”. Kliknięcie ma otwierać właściwy wątek lub ogłoszenie. Sprawdź błąd przy niepustej liście oraz ustawienia tylko „W aplikacji” i „Wyłączone”.

9. **Profil i rejestracja gościa** — edytuj imię, dzielnicę, telefon i dzieci, zmień język oraz sprawdź zapis ustawień. Zarejestruj konto gościa z profilu i potwierdź, że pozostaje ten sam `user.id`, dane i ogłoszenia. Sprawdź ostrzeżenie o przełączeniu konta oraz trwałość danych po restarcie aplikacji.

10. **Usunięcie konta** — uruchom preflight usunięcia konta, sprawdź ostrzeżenia o innych aplikacjach i potwierdź usunięcie. Po sukcesie aplikacja ma wrócić do Welcome, a pliki użytkownika z bucketów ogłoszeń i czatu mają zostać usunięte.

11. **Release i warunki brzegowe** — uruchom release z kluczami Supabase i sprawdź podstawowy golden path. Uruchom release bez kluczy: ma pojawić się `MissingSupabaseKeysScreen`, bez danych preview. Sprawdź offline banner, retry po odzyskaniu sieci, wygaśniętą sesję oraz próbę wiadomości do zablokowanego użytkownika.

## KROKI DO WYKONANIA:
1. Przedstaw mi scenariusze testowe z sekcji powyżej.
2. Poproś mnie, żebym przetestował scenariusze. To jest ostatni krok przed publikacją, więc jeśli nic nie poprawimy, ta wersja trafi jako pierwsza wersja do sklepów dla końcowych użytkowników aplikacji.
3. Poproś mnie też o test na fizycznym urządzeniu w trybie `Release`. Możesz polecić mi konkretną komendę zgodną z `.vscode/launch.json`: `flutter run --release --dart-define-from-file=config/api-keys.json`. Możesz też powiedzieć, że w VSCode w zakładce `Run and Debug` mogę wybierać `Debug mode` albo `Release mode`, ale `Release mode` może uruchamiać tylko na prawdziwym urządzeniu.
4. Podkreśl, żebym skupił się na sprawdzeniu jakości i stabilności obecnych funkcji. Na tym etapie raczej nie wymyślam nowych funkcji — nowe rzeczy można dodać później w aktualizacjach. Jeśli coś nie działa, mam dać znać co.
5. Gdy zgłoszę problem, napraw go w kodzie. Jeśli da się to sensownie pokryć szybkim testem jednostkowym, dodaj taki test. Nie twórz jeszcze testów integracyjnych — decyzja o nich padnie w kolejnym kroku.
6. Po poprawce uruchom `flutter analyze`, uruchom odpowiednie szybkie testy, napraw ewentualne problemy i zacommituj.
7. Poinformuj mnie, że powinno już działać i poproś mnie o ponowną weryfikację.
8. Gdy potwierdzę, że wszystko działa — powiedz mi, że kolejny krok to `02_test-integration-decision.md` i zasugeruj mi napisanie `next`.

## FINISH
Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/07_test/02_test-integration-decision.md`.

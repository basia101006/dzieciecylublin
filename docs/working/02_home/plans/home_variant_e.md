# Home Variant E - Filter Focus Layout

## Cel wariantu
Zaawansowane filtrowanie jako główny element Home. Użytkownik widzi pola filtrowania od razu i może wyszukać konkretną rzecz (po dzielnicy, kategorii, cenie) bez konieczności przeszukiwania ofert. Platforma Sprzedażowa jako pierwsza opcja w filtrach.

## Opisowa nazwa wariantu
Filter Focus Layout

## Dlaczego pasuje do tej apki
Użytkownicy aplikacji marketplace często wiedzą, czego dokładnie szukają (np. "ubranie 3-letnie", "rower dziecięcy", "kubek z nadrukiem"). Umieszczenie filtrowania na samym początku Home oszczędza czas i pozwala na szybkie znalezienie odpowiedniej oferty. Platforma Sprzedażowa jako pierwsza kategoria w filtrze natychmiast komunikuje typ wyników.

## Archetyp
Filter / Search oriented

## Gęstość
Wyższa - pola filtrowania wyświetlone od razu, wyniki pojawiają się dynamicznie poniżej. Wymaga interakcji użytkownika, ale daje natychmiastową wartość.

## Pierwszy fokus wzroku
Pasek filtrowania na samej górze ekranu z placeholderem "Filtruj: dzielnica, kategoria, cena".

## Główne CTA
"+ Dodaj rzecz" dostępne zawsze na dole ekranu, ale drugoplanowe względem filtrowania. Po wybraniu filtracji → CTA staje się aktywne (lub pojawia się nowy ekran z ofertami).

## Visual direction
Live filtering przy typed tekstu - wyniki pojawiają się dynamicznie poniżej pola wyszukiwania. Szybki podgląd ofert po sformatowaniu filtrów. Podział na sekcje: "Polecane", "Nowość", "W pobliżu".

## ThemeData notes
- Poles filtrowania wyraźne z ikonami obok pól
- Wyniki w niższej części ekranu z wyraźnym podziałem na sekcje
- Całe UI jasne, czytelne, przewidywalne

## Paleta kolorów
- Poles filtrowania: biała ramka #FFFFFF z cienkim border #E0E0E0, tło wewnątrz pola #FAFAFA
- Ikony przy polach filtrowania: #757575 (search, location, price filter icons)
- Tytuł sekcji wyników: #212121, czcionka pogrubiona
- Wyniki ofert: białe tło z shadow, rounded corners 8px
- "+ Dodaj rzecz": #5D4037 (brązowy), pojawia się na dole jako przyciel drugoplanowy

## Typografia
- Placeholder w polu filtrowania: 16px, kolor #757575, font italic
- Tekst wprowadzony do filtrowania: 16px, #212121, FontWeight.normal
- Nagłówek sekcji wyników: 18px, FontWeight.bold
- Opis oferty: 14px, #757575

## Komponenty i spacing
- Pasek filtrowania na samej górze: wysokość 60px, width: full width ekranu
- Podział na 3 sekcje filtrowania: (1) Dzielnica, (2) Kategoria, (3) Cena
- Każda sekcja filtrowania: ikona po lewej, pole tekstowe po prawej, odstęp 8px między sekcjami
- Wyniki ofert: siatka lub lista poniżej filtrowania, padding 16px
- "+ Dodaj rzecz": na środku doło, width: double.infinity, pojawia się pod filtrowaniem

## Kształty, głębia i motion
- Border radius: 8px dla pól filtrowania i kart z ofertami
- Box shadow: lekki shadow dla pól filtrowania (2dp), karty ofert (4dp)
- Motion: 
  - Live filter: wyniki pojawiają się zanimacją fade-in 200ms przy każdym literze
  - Filtrowanie w czasie rzeczywistym - nie ma przyciela "Apply", wyniki pojawiają się automatycznie
  - Po kliknięciu w ofertę: expand animation 300ms karty oferty

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel:
- Pojawia się na dole ekranu pod sekcją filtrowania (nie dominuje)
- Kolor tła: #5D4037 (brązowy)
- Kolor tekstu: Colors.white
- FontSize: 18, FontWeight.bold
- Shape: BorderRadius.circular(24)
- Pozycja: Center dolnie, pojawia się dynamicznie po sformatowaniu filtrowania lub jako stały element pod filtrowaniem

## Informacje zostawione na Home
- Pasek filtrowania na samej górze (3 sekcje: dzielnica, kategoria, cena)
- Miejsce na wyniki ofert poniżej filtrowania (dynamiczne, pojawiają się przy typed tekstu)
- "+ Dodaj rzecz" na dole (drugoplanowy, pojawia się po filtrowaniu lub jest stały na dole)
- Brak widocznej siatki kategorii na start - skupienie na filtrach

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po sformatowaniu filtrowania → ekran z ofertami spełniającymi kryteria
- Bottom sheet z dodatkowymi opcjami filtrowania (np. stan przedmiotu, wiek dziecka)
- Szczegóły oferty po kliknięciu w wynik

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_e.dart
lib/features/home/ui/widgets/filter_bar.dart (nowy widget paska filtrowania)
lib/features/home/ui/widgets/filter_results_area.dart (obszar wyników poniżej filtrowania)
```

## Układ ekranu
1. Góra: Pasek filtrowania (3 sekcje: dzielnica, kategoria, cena) - wysokość 60px
2. Środek: Wyniki ofert dynamiczne - pojawiają się poniżej filtrowania, siatka lub lista
3. Dół: "+ Dodaj rzecz" - przyciel pojawia się pod filtrowaniem/wynikami

## Fake data
- Pasek filtrowania: placeholder "Wybierz dzielnicę" / "Wybierz kategorię" / "Wybierz cenę"
- 3 sekcje filtrowania z ikonami: lokalizacja (ikona mapy), kategoria (ikona kwiatka/zyrki), cena (ikona dolara)
- Wyniki ofert fake: 3-5 ofert z danymi: tytuł, cena, nazwa dzielnicy, zdjęcie placeholder
- "+ Dodaj rzecz": stały tekst, pojawia się pod filtrowaniem

## Nawigacja
- Tapping w pole filtrowania → aktywacja pola, klawiatura pojawia się, placeholder znika
- Typowanie w pole filtrowania → live results pojawiają się poniżej (automatycznie, bez przyciela Apply)
- Tapping w ofertę → ekran szczegółowy oferty
- Tapping w "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia

## Główny gest i mikrointerakcje
- Primary gesture: Typowanie w pole filtrowania (kliknięcie w pole, wpisanie tekstu)
- Micro-interactions:
  - Live filter: wyniki pojawiają się fade-in 200ms przy każdym nowym znaku
  - Ikony przy polach filtrowania: pulsacja 2s (optional, przyciągająca uwagę)
  - Przy długości tekstu > 0: ikona "clear" (x) po prawej stronie pola do wyczyszczenia filtrowania
  - Expand animation 300ms karty oferty po kliknięciu
  - Fade-out "+ Dodaj rzecz" przy bardzo długim tekście filtrowania (opcjonalnie)

## Sub-ekrany lub placeholdery
- HomeVariantEScreen (preview z paskiem filtrowania)
- Filter results screen (po sformatowaniu filtrowania)
- Add listing screen

## Kryteria akceptacji
- [ ] Pasek filtrowania na samej górze ekranu (3 sekcje: dzielnica, kategoria, cena)
- [ ] Ikony przy polach filtrowania (lokalizacja, kategoria, cena)
- [ ] Live filtering - wyniki pojawiają się przy typed tekście (fade-in 200ms)
- [ ] "+ Dodaj rzecz" pojawia się na dole pod filtrowaniem (lub jest stały element)
- [ ] Wyniki ofert dynamiczne, aktualizowane przy każdym znaku
- [ ] Tapping w ofertę otwiera ekran szczegółowy
- [ ] Tapping w "+ Dodaj rzecz" otwiera ekran dodawania ogłoszenia
- [ ] Layout dostosowuje się do różnych szerokości ekranu (pasek filtrowania responsywny)
- [ ] Tekst w placeholderach i filtrach jest czytelny
- [ ] Brak błędów flutter analyze
- [ ] Filtrowanie nie blokuje interakcji użytkownika (nie "zamraża" aplikacji)

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_e.dart`, klasa `HomeVariantEScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantEScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Wartości filtrów i live results trzymane lokalnie (`StatefulWidget` + `setState`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: pasek filtrów (dzielnica, kategoria, cena) na górze.
- Główne CTA: pill „+ Dodaj rzecz” na dole, celowo drugoplanowy.
- Drugorzędne: wyniki ofert pojawiające się pod filtrami.
- Do tej samej wagi nie podbijamy: CTA ani pojedynczych kart wyników.

## Anti-noise
- Nie ma przycisku „Apply” — wyniki aktualizują się na bieżąco.
- Nie pokazujemy siatki wszystkich kategorii ani tekstów marketingowych.
- Fokus wspiera pole filtrów i natychmiastowa reakcja wyników.
- Różnica od pozostałych: filtrowanie jako główna interakcja Home.

## Anty-klon
- Różni się od pozostałych live-filteringiem zamiast przeglądania kategorii.
- Celowo nie robi: pełnego katalogu kategorii na starcie.
- Gest, który musi działać po implementacji: wpisywanie/zmiana filtra aktualizująca wyniki.

## Don't make me think
- Pierwsze, co user widzi: trzy pola filtrów.
- Pierwsze, co ma zrobić: wpisać lub wybrać filtr.
- Celowo ukryte poza Home: pełny katalog, dodatkowe filtry w bottom sheetcie, szczegóły ofert.
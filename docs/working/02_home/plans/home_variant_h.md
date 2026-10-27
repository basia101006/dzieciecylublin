# Home Variant H - Search Bar First

## Cel wariantu
Wyszukiwanie jako pierwszy element Home. Użytkownik wpisuje szukany przedmiot, a system wyświetla dopasowane oferty. Platforma Sprzedażowa jako domyślna kategoria wyszukiwania.

## Opisowa nazwa wariantu
Search Bar First

## Dlaczego pasuje do tej apki
Wielu użytkowników aplikacji marketplace wchodzi z konkretnym celem - szukać konkretnego przedmiotu (np. "rower dziecięcy", "kubek z nadrukiem", "zabawka 2-latka"). Umieszczenie wyszukiwarki na samej górze ekranu natychmiast pozwala na rozpoczęcie wyszukiwania bez zbędnego przewijania czy naciskania w kategorii. Platforma Sprzedażowa jako domyślna kategoria wyszukiwania immediately komunikuje typ wyników.

## Archetyp
Search / Find

## Gęstość
Średnia - pole wyszukiwania na pełnej szerokości na górze, wyniki wyszukiwania poniżej. Skupienie na znalezieniu konkretnego przedmiotu, a nie przeglądanie wszystkich kategorii.

## Pierwszy fokus wzroku
Pasek wyszukiwania na samej górze ekranu z placeholderem "Co szukasz? Wpisz nazwę przedmiotu...".

## Główne CTA
"+ Dodaj rzecz" na dole ekranu, ale drugoplanowe względem wyszukiwania. Po wpisaniu tekstu i wybraniu oferty → CTA staje się aktywne (lub pojawia się ekran z ofertami).

## Visual direction
Live search results pojawiające się poniżej pola wyszukiwania, sugerowane kategorie po wpisaniu tekstu, animacja "pływania" wyników do ekranu. Szybki podgląd ofert pod podaniem pierwszych liter.

## ThemeData notes
- Pole wyszukiwania wyróżnione, ikona lupy po lewej
- Wyniki wyszukiwania w niższej części z wyraźnym podziałem
- Całość jasna, czytelna, przewidywalna

## Paleta kolorów
- Pole wyszukiwania: biała ramka #FFFFFF z cienkim border #E0E0E0, tło wewnątrz #FAFAFA
- Ikona lupy: #757575 (po lewej stronie pola)
- Tekst wpisywany: #212121, czytelny na tle pola wyszukiwania
- Wyniki wyszukiwania: białe tło z shadow, rounded corners 8px
- "+ Dodaj rzecz": #5D4037 (brązowy), pojawia się na dole jako przyciel drugoplanowy
- Tytuł sekcji wyników: #212121, czcionka pogrubiona

## Typografia
- Placeholder w polu wyszukiwania: 16px, kolor #757575, font italic
- Tekst wpisywany: 16px, #212121, FontWeight.normal
- Nazwa kategorii wyników: 14px, FontWeight.w600
- Opis oferty w wynikach: 12px, #757575

## Komponenty i spacing
- Pasek wyszukiwania na samej górze: wysokość 60px, width: full width ekranu
- Pole wyszukiwania: height 48px wewnątrz paska filtrowania, padding lewe 16px (dla ikony lupy + pole tekstowe)
- Ikona lupy: 24px x 24px, po lewej stronie pola tekstowego
- Wyniki wyszukiwania: siatka lub lista poniżej filtrowania, padding 16px
- "+ Dodaj rzecz": na środku doło, width: double.infinity, pojawia się pod wynikami wyszukiwania

## Kształty, głębia i motion
- Border radius: 8px dla pola wyszukiwania i kart z wynikami
- Box shadow: lekki shadow dla pola wyszukiwania (2dp), karty wyników (4dp)
- Motion:
  - Live search: wyniki pojawiają się zanimanim fade-in 200ms przy każdym literze
  - Przy wpisywaniu tekstu: ikona "clear" (x) pojawia się po prawej stronie pola gdy tekst > 0
  - Expand animation 300ms karty oferty po kliknięciu
  - Fade-out "+ Dodaj rzecz" przy bardzo długim tekście wyszukiwania (opcjonalnie)

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel:
- Pojawia się na dole ekranu pod sekcją wyników wyszukiwania (nie dominuje)
- Kolor tła: #5D4037 (brązowy)
- Kolor tekstu: Colors.white
- FontSize: 18, FontWeight.bold
- Shape: BorderRadius.circular(24)
- Pozycja: Center dolni, pojawia się dynamicznie po sformatowaniu wyszukiwania lub jako stały element pod wyszukiwaniem
- Animacja: fade-in 300ms pojawianie się

## Informacje zostawione na Home
- Pasek wyszukiwania na samej górze (pełna szerokość, placeholder "Co szukasz?")
- Wyniki wyszukiwania dynamiczne poniżej pola (po typed tekście)
- "+ Dodaj rzecz" na dole (drugoplanowy, pojawia się po wyszukiwaniu lub stały na dole)
- Brak widocznej siatki kategorii na start - skupienie na wyszukiwaniu

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po wpisaniu tekstu i wybraniu oferty → ekran z ofertami spełniającymi kryteria wyszukiwania
- Bottom sheet z doprecyzowaniem wyszukiwania (np. "tylko moja dzielnica", "tylko darmowe")
- Szczegóły oferty po kliknięcie w wynik wyszukiwania

## Struktura plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_h.dart
lib/features/home/ui/widgets/search_bar_widget.dart (nowy widget paska wyszukiwania)
lib/features/home/ui/widgets/search_results_area.dart (obszar wyników poniżej wyszukiwania)
```

## Układ ekranu
1. Góra: Pasek wyszukiwania (pełna szerokość, wysokość 60px z placeholderm)
2. Środek: Wyniki wyszukiwania dynamiczne - pojawiają się poniżej pola wyszukiwania, siatka lub lista
3. Dół: "+ Dodaj rzecz" - przyciel pojawia się pod wynikami wyszukiwania

## Fake data
- Pasek wyszukiwania: placeholder "Co szukasz? Wpisz nazwę przedmiotu..."
- Przy początkowym stanie: tekst "Wpisz coś, aby znaleźć oferty" lub puste pole z hintem
- Wyniki wyszukiwania fake: 3-5 ofert po wpisaniu kilku znaków (np. "rei" → pokaż oferty z "rower", "kubek" itd.)
- "+ Dodaj rzecz": stały tekst na dole ekranu (po wyniki lub jako stały element)

## Nawigacja
- Tapping w pole wyszukiwania → aktywacja pola, klawiatura pojawia się, placeholder znika
- Typowanie w pole wyszukiwania → live results pojawiają się poniżej (automatycznie, bez przyciela Apply)
- Tapping w ofertę w wynikach → ekran szczegółowy oferty
- Tapping w "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia
- Ikona "clear" (x) po prawej stronie pola gdy tekst > 0 → czyszczenie pola wyszukiwania

## Główny gest i mikrointerakcje
- Primary gesture: Typowanie w pole wyszukiwania (kliknięcie w pole, wpisanie tekstu)
- Micro-interactions:
  - Live search: wyniki pojawiają się fade-in 200ms przy każdym nowym znaku
  - Ikona "clear" (x) pojawia się po prawej stronie pola gdy tekst > 0, tapping → czyszczenie pola
  - Przekazywaniefocus na pole wyszukiwania przy tapingu (klawiatura pojawia się automatycznie)
  - Expand animation 300ms karty oferty po kliknięciu
  - Fade-out ikony lupy lub zmiana koloru pola przy focus (ease curve)

## Sub-ekrany lub placeholdery
- HomeVariantHScreen (preview z paskiem wyszukiwania)
- Search results screen (po wpisaniu tekstu i znalezieniu ofert)
- Add listing screen

## Kryteria akceptacji
- [ ] Pasek wyszukiwania na samej górze ekranu (pełna szerokość, placeholder "Co szukasz?")
- [ ] Live filtering - wyniki pojawiają się przy typed tekście (fade-in 200ms)
- [ ] Ikona lupy po lewej stronie pola wyszukiwania
- [ ] Ikona "clear" (x) pojawia się po wpisaniu tekstu
- [ ] "+ Dodaj rzecz" pojawia się na dole pod wynikami wyszukiwania (lub stały element)
- [ ] Wyniki wyszukiwania dynamiczne, aktualizowane przy każdym znaku
- [ ] Tapping w ofertę w wynikach otwiera ekran szczegółowy
- [ ] Tapping w "+ Dodaj rzecz" otwiera ekran dodawania ogłoszenia
- [ ] Layout dostosowuje się do różnych szerokości ekranu (pasek wyszukiwania responsywny)
- [ ] Tekst w placeholderach i filtrach jest czytelny
- [ ] Brak błędów flutter analyze
- [ ] Aplikacja nie "zamraża" podczas wpisywania tekstu (live search nie blokuje UI)

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_h.dart`, klasa `HomeVariantHScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantHScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Zapytanie i live results trzymane lokalnie (`StatefulWidget` + `TextEditingController`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: pasek wyszukiwania na samej górze.
- Główne CTA: pill „+ Dodaj rzecz” na dole, celowo drugoplanowy.
- Drugorzędne: wyniki wyszukiwania pojawiające się pod polem.
- Do tej samej wagi nie podbijamy: CTA ani kart wyników.

## Anti-noise
- Nie ma przycisku „Apply” ani siatki kategorii na starcie.
- Nie dodajemy długich tekstów — tylko placeholder i krótkie wyniki.
- Fokus wspiera pole wyszukiwania i natychmiastowe wyniki.
- Różnica od pozostałych: wyszukiwanie jako pierwsza i główna interakcja.

## Anty-klon
- Różni się od pozostałych live-searchiem zamiast przeglądania kategorii.
- Celowo nie robi: pełnego katalogu kategorii na Home.
- Gest, który musi działać po implementacji: wpisywanie tekstu aktualizujące wyniki.

## Don't make me think
- Pierwsze, co user widzi: pasek wyszukiwania.
- Pierwsze, co ma zrobić: wpisać szukaną rzecz.
- Celowo ukryte poza Home: katalog kategorii, filtry w bottom sheetcie, szczegóły ofert.
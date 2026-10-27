# Home Variant J - Category-specific Home with Dedicated CTA

## Cel wariantu
Każda kategoria ma własny ekran startowy z dedykowanym CTA - personalizacja od razu po wejściu do aplikacji. Użytkownik wybiera kategorię na start, a następnie przekierowuje do dedykowanego widoku dla tej kategorii z odpowiednim CTA.

## Opisowa nazwa wariantu
Category-specific Home with Dedicated CTA

## Dlaczego pasuje do tej apki
Dzięki temu, że każda kategoria ma własny ekran startowy, unikamy mieszania różnych typów ofert na jednym ekranie. Użytkownik, który szuka np. "korepetycji", od razu trafia w odpowiednie miejsce, zamiast przeglądać oferty z wszystkich kategorii. Platforma Sprzedażowa jako pierwsza proponowana kategoria na start - użytkownik ma wybór, czego szuka, a aplikacja natychmiast kieruje go do odpowiedniego widoku.

## Archetyp
Personalized / Customized

## Gęstość
Zmienna - zależy od wybranej kategorii przez użytkownika. Przy wyborze kategorii ekran jest czysty i skupiony na jednym typie ofert.

## Pierwszy fokus wzroku
Pytanie "Co dzisiaj szukasz?" z wyborem kategorii pod nim - Platforma Sprzedażowa jako pierwsza opcja na liście kategorii do wyboru.

## Główne CTA
Po wybraniu kategorii → dedykowany CTA dla wybranej kategorii (np. "Pokaż oferty Sprzedaj" dla Platformy Sprzedażowej, "Zobacz Atrakcje" dla Atrakcji itd.). Na samym początku ekran pyta "Co szukasz?" z listą kategorii.

## Visual direction
Płynne przejście po wyborze kategorii - animacja transformacji ekranu głównego w dedykowany ekran kategorii. Efekt rozmycia tła (blur) podczas przejścia. Lista kategorii pojawia się pod pytaniem "Co szukasz?".

## ThemeData notes
- Różne palety kolorów dla różnych kategorii, ale spójna typografia
- Podczas przejścia między ekranami - efekt blur tła
- Spójna struktura nawigacji po podziale kategorii

## Paleta kolorów
- Ek początkowy: białe tło #FFFFFF, pytanie "Co szukasz?" w kolorze #212121, lista kategorii w neutralnym kolorze #757575
- Po wyborze Platformy Sprzedażowej: tło przekształca się w ciepły brąz #FFC107 (pomarańczowy/brązowy), CTA zmienia się w "Pokaż oferty Sprzedaj" w kolorze #5D4037 (ciemniejszy brąz)
- Po wyborze Atrakcji: tło w energiczny żółty #FFEB3B, CTA "Zobacz Atrakcje" w kolorze #FFC107
- Każda kategoria ma swój akcentowy kolor (10 różnych odcieni earth tones)
- CTA po wyborze: zawsze czytelny na tle wybranej kategorii

## Typografia
- Pytanie "Co szukasz?": 24px, FontWeight.bold, środek ekranu początkowego
- Nazwy kategorii na liście: 16px, FontWeight.w600, po lewej stronie listy
- CTA po wyborze kategorii: 18px, FontWeight.bold, na przycielu pod listą kategorii

## Komponenty i spacing
- Ek początkowy: pytanie "Co szukasz?" na środku, lista kategorii 10 pozycji pod pytaniem, odstęp 16px między pozycjami listy
- Lista kategorii: wysokość ca. 400px, width: full screen, 10 pozycji z ikonami i nazwami kategorii
- CTA po wyborze: wysokość 56px, width: double.infinity, na środku dolnej części ekranu po wyborze kategorii
- Spacing: 16px pionowo między elementami na ekranie początkowym

## Kształty, głębia i motion
- Border radius: 8px dla przycieli CTA i pól listy kategorii
- Box shadow: łagodny shadow dla ekranu początkowego, bardziej wyrazisty po wyborze kategorii
- Motion:
  - Płynne przejście po wyborze kategorii: transform animation 300ms (ekran główny przekształca się w ekran kategorii)
  - Efekt blur tła podczas przejścia (blur effect 8dp)
  - Pojawienie się CTA po wyborze: fade-in 200ms
  - Animacja wybierania kategorii: scale 1.0→1.05 przy tapping w pozycję listy

## Treatment głównego CTA
Po wybraniu kategorii → dedykowany CTA dla wybranej kategorii:
- Kolor tła: zależy od wybranej kategorii (każda ma swój akcentowy kolor)
- Kolor tekstu: zawsze czytelny na tle wybranej kategorii (kontrast)
- FontSize: 18px, FontWeight.bold
- Shape: BorderRadius.circular(24) lub typ "pill"
- Pozycja: na środku dolnej części ekranu po wyborze kategorii
- Animacja: pojawienie się fade-in 200ms po wyborze kategorii, transformacja ekranu 300ms

## Informacje zostawione na Home (stan początkowy)
- Pytanie "Co szukasz?" na środku ekranu
- Lista 10 kategorii do wyboru (Platforma Sprzedażowa jako pierwsza na liście)
- Brak widocznych ofert na ekranie początkowym - skupienie na wyborze kategorii

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po wybraniu kategorii → dedykowany ekran ofert dla wybranej kategorii (bez mieszania z innymi kategoriami)
- Bottom sheet z informacją o tym, co możesz znaleźć w wybranej kategorii (opcjonalnie)
- Szczegóły oferty po kliknięcie w ofertę na dedykowanym ekranie

## Struktura plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_j.dart
lib/features/home/ui/widgets/category_selector.dart (widget wyboru kategorii na start)
lib/features/home/ui/widgets/dedicated_cta.dart (dedykowany CTA po wyborze kategorii)
```

## Układ ekranu (stan początkowy)
1. Środek: Pytanie "Co szukasz?" (24px, FontWeight.bold)
2. Pod pytaniem: Lista 10 kategorii do wyboru (16px, FontWeight.w600, ikony po lewej, nazwa po prawej)
3. Dół: Opcjonalnie informacja "Wybierz kategorię aby zobaczyć oferty"

## Układ ekranu (po wyborze kategorii Platforma Sprzedażowa)
1. Przekształcony ekran w dedykowany widok ofert Sprzedażowych
2. Dedykowany CTA: "Pokaż oferty Sprzedaj" (przyciel, kontrastowy do nowego tła)
3. Lista ofert sprzedażowych (bez mieszania z kategoriami non-sprzedażowymi)

## Fake data
- Ek początkowy: pytanie "Co szukasz?" i lista 10 kategorii z ikonami (Platforma Sprzedażowa jako pierwsza, reszta: Atrakcje, Wydarzenia, Edukacja itd.)
- Po wyborze Platformy Sprzedażowej: tło transformuje się w kolor #FFC107, CTA zmienia się w "Pokaż oferty Sprzedaj" w kolorze #5D4037
- Po wyborze Atrakcji: tło w kolor #FFEB3B, CTA "Zobacz Atrakcje" w kolorze #FFC107
- Reszta kategorii: własne akcentowe kolory (różne odcje earth tones)

## Nawigacja
- Tapping w którykolwiek z 10 kategorii na ekranie początkowym → przekierowanie do dedykowanego ekranu ofert dla wybranej kategorii
- Wybór Platformy Sprzedażowej → ekran ofert sprzedażowych z CTA "Pokaż oferty Sprzedaj"
- Wybór Atrakcji → ekran atrakcji z CTA "Zobacz Atrakcje"
- Dedykowany CTA → ekran ofert dla wybranej kategorii (kontynuacja nawigacji)
- Możliwość powrotu do ekranu początkowego ("Co szukasz?") z poziomu dedykowanego ekranu (ikona powrotu/back arrow)

## Główny gest i mikrointerakcje
- Primary gesture: Tapping w którąkolwiek z 10 kategorii na ekranie początkowym
- Micro-interactions:
  - Płynne przejście po wyborze kategorii: transform animation 300ms (ekran przekształca się w ekran kategorii z efektem blur tła)
  - Tapping w pozycję listy: scale 1.0→1.05 z wibracją haptiki (opcjonalnie)
  - Pojawienie się dedykowanego CTA: fade-in 200ms po wyborze kategorii
  - Efekt fade-out ekranu początkowego przy przejściu do dedykowanego ekranu (300ms)
  - Animacja powrotu do ekranu początkowego (ikona back arrow): fade-in 200ms

## Sub-ekrany lub placeholdery
- HomeVariantJScreen (preview ek początkowy z pytaniem i listą kategorii)
- Dedykowany ekran ofert po wyborze kategorii (placeholder z listą ofert dla wybranej kategorii)
- Add listing screen

## Kryteria akceptacji
- [ ] Ek początkowy zawiera pytanie "Co szukasz?" i listę 10 kategorii do wyboru
- [ ] Platforma Sprzedażowa jako pierwsza opcja na liście kategorii
- [ ] Tapping w którykolwiek z 10 kategorii powoduje przekierowanie do dedykowanego ekranu ofert
- [ ] Po wyborze Platformy Sprzedażowej: tło przekształca się i pojawia się dedykowany CTA "Pokaż oferty Sprzedaj"
- [ ] Po wyborze innych kategorii: odpowiednie tło i CTA dostosowane do kategorii
- [ ] Płynne przejście (transform animation 300ms) po wyborze kategorii z efektem blur tła
- [ ] Dedykowany CTA pojawia się fade-in 200ms po wyborze kategorii
- [ ] Layout dostosowuje się do różnych szerokości ekranu (ek początkowy + dedykowane ekrany kategorii)
- [ ] Tekst i elementy są czytelne na różnych tłach kolorowych (każda kategoria ma swój kolor)
- [ ] Brak błędów flutter analyze
- [ ] Możliwość powrotu do ekranu początkowego z dedykowanych ekranów kategorii (ikona back arrow)
- [ ] Każda kategoria ma swój unikalny kolor akcentowy (10 różnych odcieni)

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_j.dart`, klasa `HomeVariantJScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantJScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Wybrana kategoria i stan przejścia trzymane lokalnie (`StatefulWidget` + `setState`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: pytanie „Co szukasz?” na ekranie początkowym.
- Główne CTA: dedykowany pill dla wybranej kategorii, pojawiający się po wyborze.
- Drugorzędne: lista 10 kategorii i ikona powrotu na dedykowanym ekranie.
- Do tej samej wagi nie podbijamy: pojedynczych pozycji listy ani efektu blur.

## Anti-noise
- Na ekranie startowym nie ma ofert — tylko pytanie i lista kategorii.
- Nie mieszamy ofert różnych kategorii na jednym ekranie.
- Fokus wspiera pytanie, lista kategorii i jeden dedykowany CTA.
- Różnica od pozostałych: wybór kategorii prowadzi do dedykowanego ekranu.

## Anty-klon
- Różni się od pozostałych personalizacją ekranu po wyborze kategorii.
- Celowo nie robi: wspólnego feedu wszystkich kategorii na Home.
- Gest, który musi działać po implementacji: tap w kategorię przełączający na dedykowany ekran.

## Don't make me think
- Pierwsze, co user widzi: „Co szukasz?” i lista kategorii.
- Pierwsze, co ma zrobić: wybrać kategorię.
- Celowo ukryte poza Home: oferty do momentu wyboru kategorii, szczegóły, formularz dodawania.
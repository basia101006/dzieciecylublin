# home_variant_c.md

## Cel
Interaktywny swipe deck ofert – użytkownik przeciska oferty w lewo/prawo, podobnie jak w aplikacjach randkowych, decydując czy oddać rzecz czy oddać dalej. Główna interakcja to gest swipingu.

## Opisowa nazwa wariantu
Swipe Deck Items

## Dlaczego pasuje do tej apki
Użytkownicy lubią przeciskać karty – naturalne dla mobilnych urządzeń, szybkie przeglądanie ofert, decydowanie "daję / szukam". Gest swipingu jest intuicyjny na touchach i angażuje użytkownika dłużej niż statyczne karty.

## Archetyp
Decyzja / Selekcja

## Gęstość
Niska – jeden element na ekranie w głównym widoku (karta oferty)

## Pierwszy fokus wzroku
Środek ekranu – karta oferty do swipingu

## Visual direction
Carousel kart z zdjęciem, ceną, stanem, wyraźna animacja tilt podczas swipingu, numer oferty "1 z 10"

## ThemeData notes
Karty z spójną strukturą, cień, lekki gradient, kolorowe akcenty na górze (panda), czytelna hierarchia informacji

## Paleta kolorów
- Tło główne: biały (#FFFFFF)
- Karta oferty: biała (#FFFFFF) z lekkimi cieniami #E0E0E0
- Akcent górny (panda na karcie): #4A90E2 (niebieski)
- Tekst primary: ciemny szary (#212121)
- Tekst sekundarny: średni szary (#757575)

## Typografia
- Tytuł oferty: Headline Small, wag 600, center within card
- Cena oferty: Body Large, wag 500
- Stan oferty: Caption, wag 400, tag kolorystycznie (zielony = oddana, pomarańczowa = dostępna)
- Numer oferty: Overline, wag 400

## Komponenty i spacing
- Karta oferty: wysokość 200dp, szerokość pełna ekranu minus 32px paddingu, promień 12px, cień 2dp
- Przyciski akcji w stopce karty: min 40x40px, odstęp między przyciskami 8px
- Numer oferty: "1 z 10" – nad kartą, mały promień 4px

## Kształty, głębią i motion
- Animacja tilt podczas swipingu: 200ms, ease-out, kąt maksymalny 15 stopni
- Snap animation: 150ms snap w kierunku swipu
- Hover state: karta lekko się powiększa 1.02x przyciśnięcia
- Poświęcenie oferty: karta "znika" w kierunku swipu z animacją 200ms

## Treatment głównego CTA
Główny CTA to gest swipowania samego w lewo/prawo – wizualna strzałka na dole ekranu wskazująca kierunek "Oddaj / Weź". Alternatywnie – przyciel "Zobacz ofertę" po lewym swipie.

## Hierarchy contract
1. Najważniejsza: karta oferty do swipingu (środek ekranu)
2. Drugorzędne: numer oferty "1 z 10" na górze, przyciski akcji w stopce karty
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego poza kartą, długiego tekstu wewnątrz karty, elementów rywalizujących o uwagę poza kartą

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Numer oferty "1 z 10" (podczas przeglądania)
- Szybki podgląd: "Przeciągnij w lewo lub w prawo, by zdecydować"
- Główna informacja: "Decyduj co z tym zrobisz"

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęć oferty
- Dane kontaktowe (anonymizowane)
- Lokalizacja dzielnicy oferty
- Przyciel "Zapisz ulubioną"

## Struktura plików
- `lib/features/home/ui/widgets/swipe_card.dart` – główny widget oferty do swipingu
- `lib/features/home/ui/widgets/swipe_controls.dart` – przyciski directions (left/right)
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home z swipe deck
- `lib/features/home/models/offer_model.dart` – model oferty do przeciągania
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Górny pasek: tytuł aplikacji "Dziecięcy Lublin" + numer oferty "1 z 10" center
- Środek: karta oferty do swipingu (animated container z tilt effect)
- Dolny pasek: wizualna strzałka wskazująca kierunek "Oddaj / Weź" + przyciel "Zobacz ofertę"

## Fake data
- 10 ofert do przeciągania: "Stolik dziecięcy", "Zestaw klocki", "Rower 16'", "Książka bajkowa", "Zabawka pluszowa", "Rower 12'", "Desk child", "Educational set", "Toy collection", "Baby gear"
- Każda oferta ma unikalny zdjęcie placeholder'owe i unikalny stan (dostępna/oddana/reserved)

## Nawigacja
- Swipe left: "Oddaj/przekaż komuś innemu"
- Swipe right: "Weź dla siebie / Zainteresuj się"
- Tap w kartę: otwórz szczegóły oferty bottom sheet
- Przyciel "Zapisz ulubioną" na dole bottom sheet

## Gesty i mikrointerakcje
- Drag horizontal: przesuwanie karty w lewo/prawo prędkością zależną od szybkości palca
- Prędkość zależna od szybkości przesunięcia palcem
- Hover state: karta lekko się powiększa 1.02x przyciśnięcia
- Snap animation: karta "zjada" w wskazanym kierunku w 150ms
- Poświęcenie oferty: animacja 200ms w kierunku swipu

## Sposób podpięcia do preview
HomePreviewShell pokazuje carousel z ofertami do swipingu do testowania gestów.

## Kryteria akceptacji
- [ ] użytkownik może swipe lewo/prawo kartę płynnym gestem
- [ ] karta snapuje w odpowiednim kierunku przy puśnięciu
- [ ] animacja tilt podczas aktywnego swipingu
- [ ] stan oferty aktualizuje się po akcji (oddana/dostępna/reserved)
- [ ] bottom sheet z szczegółami otwiera się po tapie w kartę
- [ ] minimalna 3 karty w decku jednocześnie (dla testowania)
- [ ] gesty działają na obu orientacjach (portrait/landscape)
- [ ] animacja tilt jest płynna (60fps)
- [ ] Full wartości hex dla kolorów
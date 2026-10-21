# home_variant_i.md

## Cel
Hybrid Grid – dwie pandy na górze ekranu, a siatka ofert 2x3 poniżej. Połączenie dwóch światów – pandy jako główna oznaka + siatka ofert do przeglądania.

## Opisowa nazwa wariantu
Hybrid Grid

## Dlaczego pasuje do tej apki
Połączenie dwóch światów – pandy jako główna oznaka aplikacji "Dziecięcy Lublin" oraz siatka ofert do przewijania i przeglądania. Użytkownicy najpierw widzą pandy (rozpoznawalność marki), a następnie siatkę ofert do przeglądania (funkcja główna aplikacji).

## Archetyp
Połączenie / Hybrid

## Gęstość
Średnia – pandy na górze zajmują 40% wysokości ekranu, siatka ofert 2x3 zajmuje 60% dolnej części

## Pierwszy fokus wzroku
Góra ekranu – dwie pandasy

## Visual direction
Dwie pandasy na samej górze ekranu, siatka ofert 2x3 poniżej, przyciel "+ Dodaj ofertę" na dole środkowym między kolumnami siatki

## ThemeData notes
Spójna paleta przez cały ekran, pandas w tym samym stylu co na stronie głównej, siatka ofert biało-czarna z kolorowymi akcentami

## Paleta kolorów
- Góra (pandas): niebieski (#4A90E2) i różowy (#FFB6C1)
- Siatka ofert: biało-czarna z kolorowymi akcentami (cena zielona #4CAF50, stan pomarańczowy #FF5722)
- Tło: białe (#FFFFFF)

## Typografia
- Nagłówek "Dziecięcy Lublin": Headline Large, wag 700, center
- Nazwy pandas: Body Medium, wag 500, center
- Tytuł oferty w siatce: Caption, wag 400
- Cena oferty: overline, wag 400

## Komponenty i spacing
- Pandasy na górze: zajmowane 40% wysokości ekranu, rozstawione pionowo na środku ekranu, promień 24px
- Siatka ofert 2x3: zajmowana 60% dolnej części ekranu, odstęp między komórkami 16px poziomo i pionowo
- Przyciel "+ Dodaj ofertę" na dole środkowym: min 48x48px, colocado na środku między kolumnami siatki

## Kształty, głębią i motion
- Pandasy na górze: delikatne pionowe pływanie (2s loop)
- Siatka ofert: cień 2dp, animacja pojawiania się nowych komórek 200ms eased
- Przyciel na dole: delikatne powiększenie 1.05x przyciśnięcia

## Treatment głównego CTA
Główny CTA to "+ Dodaj ofertę" na dole środkowym, pod siatką ofert. Ma być widoczny, ale nie rywalizować o uwagę z pandami na górze – znajduje się bezpośrednio pod siatką, jako naturalny next step.

## Hierarchy contract
1. Pierwszym focie: dwie pandasy na górze ekranu (40% wysokości)
2. Drugim focie: siatka ofert 2x3 poniżej (60% wysokości)
3. Trzecim focie: przyciel "+ Dodaj ofertę" na dole środkowym (pozostali)
4. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego poza strukturą panday + siatka, długiego tekstu wewnątrz komórek siatki, elementów rywalizujących o uwagę poza tą strukturą

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Dwie pandasy na górze ekranu (niebieska i różowa)
- Siatka ofert 2x3 poniżej
- Przyciel "+ Dodaj ofertę" na dole środkowym, pod siatką

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęcia oferty
- Dane kontaktowe (anonymizowane)
- Lokalizacja dzielnicy oferty

## Struktura plików
- `lib/features/home/widgets/pandas_top.dart` – pandas na górze ekranu
- `lib/features/home/widgets/grid_2x3.dart` – siatka ofert 2x3 poniżej
- `lib/features/home/widgets/fab_bottom.dart` – przyciel na dole środkowym
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/models/hybrid_model.dart` – model hybrydowy

## Układ ekranu
- Góra ekranu: dwie pandasy na środku (40% wysokości)
- Środek ekranu: siatka ofert 2x3 (60% wysokości)
- Dolny pasek: przyciel "+ Dodaj ofertę" na środku między kolumnami siatki

## Fake data
- Dwie pandasy na górze: niebieska "Basia", różowa "Zosia", trzymają baloniki
- Siatka ofert 2x3: 6 ofert do pokazania (z alternacją co 2 wiersze): "Stolik dziecięcy", "Zestaw klocki", "Rower 16'", "Książka bajkowa", "Zabawka pluszowa", "Rower 12'"
- Przyciel "+ Dodaj ofertę" na dole środkowym

## Nawigacja
- Tap w pandas na górze → szczegóły oferty bottom sheet
- Tap w ofertę w siatce → szczegóły oferty bottom sheet
- Tap w przyciel "+ Dodaj ofertę" → otwórz ekran dodawania oferty

## Gesty i mikrointerakcje
- Tap w pandas na górze → animacja, szczegóły oferty
- Tap w ofertę w siatce → szczegóły oferty bottom sheet
- Tap w przyciel "+ Dodaj ofertę" → otwórz ekran dodawania oferty

## Sposób podpięcia do preview
HomePreviewShell pokazuje pandas na górze + siatkę ofert 2x3 + przyciel na dole do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] dwie pandasy na górze ekranu są widoczne i rozpoznawalne
- [ ] siatka ofert 2x3 poniżej jest wyświetlana poprawnie
- [ ] przyciel "+ Dodaj ofertę" na dole środkowym jest aktywny
- [ ] design wygląda równo w orientacjach portrait i landscape
- [ ] animacja pionowego pływania pandas jest płynna (60fps)
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
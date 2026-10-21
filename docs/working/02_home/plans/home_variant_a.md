# home_variant_a.md

## Cel
Przedstawienie dwóch pandas w centrum ekranu (Panda braciszek ubrana na niebiesko i Panda siostrzyczka ubrana na różo), które trzymają kolorowe baloniki, z chmurkami kategorii wokół oraz słońcem i uśmiechniętymi buźkami między chmurkami. Główny nacisk na wizualny design "dwie pandy" z kategoriami jako tło.

## Opisowa nazwa wariantu
Dwie Pandy i Chmurki Kategorii

## Dlaczego pasuje do tej apki
Użytkownicy (Mamy z Lublina) odpowiadają na wizualny rozpoznawalny design – dwa pandas budują zaufanie i ciepło, a chmury kategorii szybko informują, co można w aplikacji znaleźć. Projekcja emocjonalna pandas zachęca do interakcji, a kategorie ułatwiają nawigację.

## Archetyp
Opieka / Troska / Eksploracja

## Gęstość
Niska – dwa główne elementy (pandas) na środku + chmury kategorii wokół + słońce/buźki między nimi

## Pierwszy fokus wzroku
Środek ekranu – dwa pandas trzymające baloniki

## Visual direction
Miękki, dziecięcy styl, zaokrąglone krawędzie, animacje "wybubrowane", jasne kolory, miękkie kształty

## ThemeData notes
Jasne tło, pastelowe akcenty (niebieski/pomarańczowy), zaokrąglone komponenty, miękka typografia, delikatne cienie

## Paleta kolorów
- Tło główne: biało-creme (#FFF8F0)
- Niebieski (panda braciszek): #4A90E2
- Różowy (panda siostrzyczka): #FFB6C1
- Zielony (kategoria "Opieka zdrowotna"): #88C0D0
- Pomarańczowy (kategoria "Platforma Sprzedażowa"): #FF8C00
- Szary tekst: #5D4037
- Białe elementy: #FFFFFF

## Typografia
- Nazwa aplikacji: Display Large, wag 700, okrągła czcionka
- Tytuł pandas: Body Medium, wag 500
- Tekst kategorii: Caption, wag 400
- Wyśrodkowany tekst "Dziecięcy Lublin": Headline Medium, wag 600

## Komponenty i spacing
- Pandę główne: promień 24px, elevated 4dp
- Chmury kategorii: promień 16px, delikatny cień
- Słońce/buźki: promień 50%, świecący efekt
- Przycisk "+ Dodaj rzecz": min 48x48px, okrąglek

## Kształty, głębią i motion
- Radius pandas: 24px (okrągłe)
- Elevation pandas: 4dp stały, 6dp przy najechaniu
- Animacja pandas: delikatne pływanie pionowe (2s loop), mruganie oczami co 3s
- Chmury: unoszą się lentekrotnie w lewo/w prawo (1.5s loop)
- Słońce: delikatne mruganie co 4s
- Przyciśnięcie pandas: małe wibracje wibracyjne

## Treatment głównego CTA
Główny CTA to "+ Dodaj rzecz" umieszczony na dole środkiem ekranu, okrągły przycisk z ikoną plusa. Alternatywnie – tap w którąkolwiek panda otwiera bottom sheet z ofertami.

## Hierarchy contract
1. Najważniejszy: dwa pandas w centrum ekranu
2. Drugorzędne: chmury kategorii u góry i na boku, słońce/buźki między chmurkami
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego, długiego tekstu, elementów rywalizujących o uwagę użytkownika

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Ikona pandas jako maskotka aplikacji
- Szybki podgląd: "X oferta w Twojej dzielnicy"
- Główny przycisk: "+ Dodaj rzecz"

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęcia oferty
- Dane kontaktowe (anonymizowane)
- Kalendarz terminów odbioru
- Lista ulubionych ofert

## Struktura plików
- `lib/features/home/ui/widgets/panda_widget.dart` – główny widget pandas
- `lib/features/home/ui/widgets/category_cloud.dart` – chmury kategorii
- `lib/features/home/ui/widgets/sun_smiles_widget.dart` – słońce i uśmiechnięte buźki
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Górny pasek: tytuł aplikacji "Dziecięcy Lublin" + ikona pandas
- Środek: dwa pandas (niebieski i różowy) trzymające baloniki, rozmieszczone pionowo lub poziomo w zależności od orientacji
- Wokół pandas: chmury kategorii rozproszone wokół ekranu
- Między chmurki: słońce i uśmiechnięte buźki
- Dolny pasek: przyciel "+ Dodaj rzecz" centered

## Fake data
- Panda braciszek: niebieska, imię "Basia", trzyma 3 baloniki różowe, żółte, zielone
- Panda siostrzyczka: różowa, imię "Zosia", trzyma 2 baloniki niebieskie, białe
- Kategory: po 2-3 oferty w każdej z 10 kategorii
- Słońce/buźki: animowane co 2s nowy obrazek

## Nawigacja
- Tap w którąkolwiek panda → otwórz bottom sheet z ofertami
- Tap w chmurkę kategorii → nawigacja do ekranu kategorii
- Tap w słońce/bużkę → animacja losowa zmiany koloru lub animacja
- Swipe w lewo/prawo → przełączenie między ofertami w bottom sheet

## Gesty i mikrointerakcje
- Tap w panda → animacja wibracji + otwarcie bottom sheet
- Long press na panda → pokaz informacji o pandas (imie, wiek "symboliczny")
- Swipe w lewo/prawo między chmurkami kategorii
- Tap w słońce → zmiana koloru tła lub animacja "słońca wzejścia"
- Hover state (mobile: press) na pandas: małe powiększenie 1.05x

## Sposób podpięcia do preview
HomePreviewShell pokazuje centralne pandas z chmurkami kategorii do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] dwa pandas są wyśrodkowane na ekranie i widać obie postacie
- [ ] chmury kategorii są klikalne i nawigują do odpowiednich ekranów
- [ ] słońce i buźki między chmurkami animują się płynnie
- [ ] tap w panda otwiera bottom sheet z ofertami w 300ms
- [ ] przyciel "+ Dodaj rzecz" na dole ekranu jest aktywny
- [ ] design wygląda równo w orientacjach portrait i landscape
- [ ] animacja pandas (pływanie, mruganie) jest płynna (60fps)
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
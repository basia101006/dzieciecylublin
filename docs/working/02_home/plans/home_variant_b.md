# home_variant_b.md

## Cel
Główny naczesk na chmurki kategorii z pionowym pasem na górze ekranu, a pandas w dolnych rogach jako maskotka aplikacji. Użytkownik od razu widzi dostępne kategorie i może je wybrać.

## Opisowa nazwa wariantu
Category Clouds Priority

## Dlaczego pasuje do tej apki
Użytkownicy chcą szybko zobaczyć, jakie kategorie są dostępne (Platforma Sprzedażowa, Opieka zdrowotna itd.) bez czytania długich opisów. Chmury kategorii pozwalają szybko nawigować, a pandas w rogu dodają ciepła i rozpoznawalności marki.

## Archetyp
Odróżnianie / Exploracja

## Gęstość
Średnia – chmury kategorii zajmują górną część ekranu, pandas w rogach, reszta spazio na oferty

## Pierwszy fokus wzroku
Lewy górny róg – chmura "Platforma Sprzedażowa"

## Visual direction
Klastrujące chmury słów, różnej wielkości w zależności od priorytetu, delikatne animacje unoszenia się, jasne kolory tła

## ThemeData notes
Wyraźna separacja chmur liniami, spójna typografia, chmury mają lekki cień, pionowy pasek nawigacyjny ma własny styl

## Paleta kolorów
- Tło główne: biało-creme (#FFF8F0)
- Niebieski (kategoria "Platforma Sprzedażowa"): #4A90E2
- Różowy (kategoria "Nianie"): #FFB6C1
- Zielony (kategoria "Opieka zdrowotna"): #88C0D0
- Pomarańczowy (kategoria "Sklepy stacjonarne"): #FF8C00
- Fioletowy (kategoria "Zajęcia dodatkowe"): #9C27B0
- Szary tekst: #5D4037
- Białe elementy: #FFFFFF

## Typografia
- Nazwa aplikacji: Display Medium, wag 600, center
- Tytuł kategorii: Body Medium, wag 500
- Tekst oferty: Caption, wag 400
- Nagłówek "Dziecięcy Lublin": Headline Small, wag 600

## Komponenty i spacing
- Chmury kategorii: wielkość dynamiczna w zależności od priorytetu, odstęp między chmurkami 16px
- Panda w rogu: promień 20px, elevated 2dp, oddalone od rogu o 24px
- Pionowy pasek nawigacyjny: wysokość 40px, pełna szerokość ekranu z paddingiem 16px z każdej strony
- Przyciel "+ Dodaj rzecz": min 48x48px, colocado na dole center

## Kształty, głębią i motion
- Kąty chmur: 20% (lekko ostre) lub 50% (okrągłe), zależnie od preferencji wizualnej
- Elevation chmur: 2dp stały
- Animacja chmur: powolne unoszenie się w lewo/w prawo (2s loop), delikatnefade-in przy appear
- Panda w rogu: delikatne mruganie co 4s
- Przyciel nawigacji: powiększenie 1.05x przyciśnięcia

## Treatment głównego CTA
Główny CTA to "+ Dodaj rzecz" na dole ekranu, przycisk prostokątny szerokość pełna ekranu z paddingiem 24px z każdej strony. Kolor przyciela: zielony "#4CAF50" lub pomarańczowy "#FF5722".

## Hierarchy contract
1. Najważniejszy: chmury kategorii na górze ekranu
2. Drugorzędne: pandas w dolnych rogach jako maskotka aplikacji, pionowy pasek nawigacyjny
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego, długiego tekstu, elementów rywalizujących o uwagę użytkownika poza chmurkami

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Pasek nawigacyjny z chmurkami kategorii
- Licznik ofert "X dostępnych ofert w Lublinie"
- Główny przyciel "+ Dodaj rzecz" na dole

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęcia oferty
- Dane kontaktowe (anonymizowane)
- Kalendarz terminów odbioru
- Lista ulubionych ofert

## Struktura plików
- `lib/features/home/ui/widgets/category_cloud.dart` – chmury kategorii
- `lib/features/home/widgets/nav_bar.dart` – pionowy pasek nawigacyjny z chmurkami
- `lib/features/home/widgets/panda_corner.dart` – panda w dolnym rogu ekranu
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Górny pasek: tytuł aplikacji + pionowy pasek z chmurkami kategorii (10 kategorii)
- Środek: pusta przestrzeń lub minimalny tekst powitalny
- Dolny pasek: przyciel "+ Dodaj rzecz" centered
- Dolne rogi: pandas jako maskotka aplikacji (niebieski prawy dolny, różowy lewy dolny)

## Fake data
- 10 chmur kategorii z nazwami: "Platforma Sprzedażowa", "Opieka zdrowotna", "Nianie", "Atrakcje", "Zajęcia dodatkowe", "Sklepy stacjonarne", "Korepetycje", "Pogaduchy", "Wydarzenia", "Edukacja"
- Każda chmura ma przypisaną liczbę ofert: np. "Platforma Sprzedażowa (15)", "Opieka zdrowotna (8)" itd.
- Panda lewa dolna: różowa, imię "Zosia", trzyma 1 balonik
- Panda prawa dolna: niebieska, imię "Basia", trzyma 2 baloniki

## Nawigacja
- Tap w chmurkę kategorii → nawigacja do ekranu kategorii (lista ofert w danej kategorii)
- Tap w panda w rogu → pokaz bottom sheet z najnowszymi ofertami
- Swipe w lewo/prawo między chmurkami kategorii (next/prev)
- Tap w przyciel "+ Dodaj rzecz" → otwórz ekran dodawania oferty

## Gesty i mikrointerakcje
- Tap w chmurkę kategorii → nawigacja do ekranu kategorii w 300ms
- Long press na chmurkę → pokaz podglądu ofert w danej kategorii
- Swipe w lewo/prawo między chmurkami kategorii
- Tap w panda w rogu → animacja wibracji + bottom sheet z ofertami
- Hover state (mobile: press) na chmurce: małe powiększenie 1.05x

## Sposób podpięcia do preview
HomePreviewShell pokazuje górny pasek chmur + pandas w rogu + przyciel na dole do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] 10 chmur kategorii jest widocznych na górze ekranu
- [ ] każda chmura ma inną kolor i nazwę kategorii
- [ ] pandas w dolnych rogach są widoczne i rozpoznawalne
- [ ] pionowy pasek nawigacyjny działa płynnie
- [ ] przyciel "+ Dodaj rzecz" na dole ekranu jest aktywny
- [ ] design wygląda równo w orientacjach portrait i landscape
- [ ] animacja chmur unoszenia się jest płynna (60fps)
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
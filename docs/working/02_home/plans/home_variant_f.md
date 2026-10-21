# home_variant_f.md

## Cel
Widok mapy dzielnic Lublin z markerami ofert i chmurkami kategorii u góry. Użytkownik widzi gdzie oferty są w okolicy i może nawigować po mapie.

## Opisowa nazwa wariantu
Map View with Categories

## Dlaczego pasuje do tej apki
Lokalizacja dzielnic jest kluczowa w aplikacji "Dziecięcy Lublin" – użytkownik chce wiedzieć, które oferty są blisko niego, a które dalej. Mapowanie spatialne pozwala lepiej zaplanować odwody piesze z wózkiem dziecięcym.

## Archetyp
Lokalizacja / Mapowanie

## Gęstość
Średnia – mapa w tle (70% szerokości ekranu), pasek kategorii u góry (30% szerokości), markery ofert na mapie

## Pierwszy fokus wzroku
Środek ekranu – mapa dzielnic Lublin

## Visual direction
Mapa dzielnic Lublin, markery ofert, chmury kategorii jako pasek u góry, pandas w rogu jako maskotka

## ThemeData notes
Kolorystyka mapy, ikony w stylu flat, pasek kategorii w wyraźnych kolorach, mapa nie może rywalizować z markerami o uwagę

## Paleta kolorów
- Tło mapy: szare urbano (#E0E0E0)
- Markery ofert: kolorowe w zależności od kategorii (niebieski, różowy, zielony, pomarańczowy itd.)
- Pasek kategorii: biały z kolorowymi etykietami, wysokość 32px
- Pandas w rogu: niebieski (#4A90E2) i różowy (#FFB6C1)
- Tekst: ciemny szary (#212121)

## Typografia
- Nazwa dzielnicy: Body Medium, wag 500
- Liczba ofert obok markera: Caption, wag 400
- Nagłówek "Dziecięcy Lublin": Headline Small, wag 600

## Komponenty i spacing
- Mapa: szerokość 70% ekranu, wysokość dopasowana do treści
- Pasek kategorii: wysokość 32px, pełna szerokość ekranu z paddingiem 16px z każdej strony
- Markery ofert: rozmiar 32x32px, odstęp między markerami 24px
- Pandas w rogu: promień 24px, oddalone od rogu o 32px

## Kształty, głębią i motion
- Animacja powiększania przy pinch: 200ms, ease-out
- Marker pulsuje: 3s loop, subtelne
- Pandas w rogu: delikatne mruganie co 4s
- Przejście między widokami: eased slide (200ms)

## Treatment głównego CTA
Główny CTA to "+ Dodaj ofertę" na środku mapy lub na dole paska kategorii. Ma być widoczny, ale nie rywalizować o uwagę z markerami na mapie.

## Hierarchy contract
1. Jeden dominujący fokus: mapa dzielnic (70% ekranu)
2. Drugorzędne: pasek kategorii u góry (30% ekranu), markery ofert na mapie, pandas w rogu
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego, długiego tekstu na mapie, elementów rywalizujących o uwagę użytkownika poza mapą

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Mapa dzielnic Lublin z markerami ofert
- Pasek kategorii u góry z 10 kategoriami
- Pandas w rogu ekranu jako maskotka
- Główny przyciel "+ Dodaj ofertę" na środcu mapy lub na dole paska

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęcia oferty
- Dane kontaktowe (anonymizowane)
- Lokalizacja dzielnicyoferty na mapie
- Kierunek nawigacji do odbioru

## Struktura plików
- `lib/features/home/ui/widgets/map_widget.dart` – widget mapy
- `lib/features/home/widgets/category_bar.dart` – pasek kategorii u góry
- `lib/features/home/widgets/panda_map_markers.dart` – pandas w rogu mapy
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Górny pasek: tytuł aplikacji + pasek kategorii u góry (30% szerokości)
- Środek: mapa dzielnic Lublin (70% szerokości) z markerami ofert
- Dolny pasek: przyciel "+ Dodaj ofertę" na środcu mapy lub na dole paska kategorii
- Dolne rogi: pandas jako maskotka aplikacji

## Fake data
- Mapa dzielnic Lublin (uproszczona – 5-7 dzielnic)
- 10 markerów ofert rozłożonych po mapie w zależności od dzielnicy
- 10 chmur kategorii u góry z liczbą ofert obok
- Pandas w rogu ekranu (lewy dolny niebieski, prawy dolny różowy)

## Nawigacja
- Pinch zoom na mapie
- Tap w marker oferty → szczegóły oferty
- Tap w chmurkę kategorii → nawigacja do ekranu kategorii
- Swipe na mapie → przesunięcie widoku mapy
- Tap w pandas w rogu → pokaż bottom sheet z ofertami

## Gesty i mikrointerakcje
- Pinch zoom na mapie
- Tap w marker oferty → szczegóły oferty w 300ms
- Swipe na mapie → przesunięcie widoku
- Tap w chmurkę kategorii → nawigacja do ekranu kategorii
- Tap w pandas w rogu → pokaż bottom sheet z ofertami

## Sposób podpięcia do preview
HomePreviewShell pokazuje uproszczoną mapę z markerami i chmurkami kategorii do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] mapa dzielnic Lublin jest widoczna (70% szerokości ekranu)
- [ ] 10 chmur kategorii u góry z nazwami i liczbą ofert
- [ ] markery ofert na mapie w zależności od dzielnicy
- [ ] pandas w rogu ekranu są widoczne i rozpoznawalne
- [ ] przyciel "+ Dodaj ofertę" jest aktywny
- [ ] design wygląda równo w orientacjach portrait i landscape
- [ ] animacja powiększania przy pinch jest płynna (60fps)
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
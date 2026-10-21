# home_variant_g.md

## Cel
Pionowa lista ofert z szybkimi filtrami u góry – użytkownicy przewijają listę, szybko dobierając filtry. Idealne dla osób które lubią przewijać treść w pionie, a nie przeciskać kart.

## Opisowa nazwa wariantu
List View with Quick Filters

## Dlaczego pasuje do tej apki
Użytkownicy lubią przewijać listę – szybki dobór filtrów, łatwa nawigacja, brak konieczności uczenia się gestów swipu. Działa dobrze przy większej liczbie ofert, pozwala szybko znaleźć interesującą kategorię.

## Archetyp
Lista / Katalog

## Gęstość
Wysoka – lista ofert zajmuje większość ekranu, filtr u góry zajmuje minimalną przestrzeń

## Pierwszy fokus wzroku
Góra ekranu – nagłówek "Ostatnie oferty"

## Visual direction
Pionowa lista kart ofert, pask filtra u góry, każda karta ma zdjęcie, tytuł, cenę, stan

## ThemeData notes
Kartki listy z lekkim cieniem, pas filtrowalny z ikonami, spójna kolorystyka przez cały ekran

## Paleta kolorów
- Białe karty: #FFFFFF
- Niebieski pasek filtrowalny: #4A90E2
- Czarna nazwa oferty: #212121
- Pomarańczowy stan: #FF5722
- Zielony stan: #4CAF50

## Typografia
- Nagłówek "Ostatnie oferty": Headline Small, wag 600
- Tytuł oferty w karcie: Body Medium, wag 500
- Cena oferty: Caption, wag 400
- Tekst filtru: Label, wag 500

## Komponenty i spacing
- Kartki listy: wysokość 44px odstęp, szerokość pełna ekranu minus 16px paddingu lewego i prawego
- Pasek filtrowalny: wysokość 36px, pełna szerokość ekranu z paddingiem 8px z każdej strony
- Przyciel "+ Dodaj ofertę" na dole: min 48x48px, colocado na dole center

## Kształty, głębią i motion
- Powolne pojawianie się nowych wierszy przy scrollu: 300ms fade-in
- Kartka listy ma lekki cień #E0E0E0
- Przyciel na dole ma subtelne powiększenie 1.05x przyciśnięcia

## Treatment głównego CTA
Główny CTA to "+ Dodaj ofertę" jako przyciel na dole listy. Ma być widoczny, ale nie rywalizować o uwagę z kartami ofert – znajduje się na samym dole, po wszystkich kartach.

## Hierarchy contract
1. Jeden dominujący fokus: pionowa lista ofert
2. Drugorzędny: pasek filtrowalny u góry, przyciel na dole
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego poza samymi kartami ofert, długiego tekstu wewnątrz kart, elementów rywalizujących o uwagę użytkownika poza główną listą

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Nagłówek "Ostatnie oferty"
- Lista ofert (każda karta: zdjęcie, tytuł, cena, stan)
- Przyciel "+ Dodaj ofertę" na dole listy

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęcia oferty
- Dane kontaktowe (anonymizowane)
- Lokalizacja dzielnicy oferty

## Struktura plików
- `lib/features/home/ui/widgets/list_item.dart` – pojedyncza karta oferty w liście
- `lib/features/home/widgets/quick_filter_bar.dart` – pasek filtrowalny u góry
- `lib/features/home/lists/offer_list.dart` – lista ofert
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Góra ekranu: nagłówek "Ostatnie oferty" + pasek filtrowalny (36px wysokości)
- Środek: pionowa lista kart ofert (scrollowalna)
- Dolna część ekranu: przyciel "+ Dodaj ofertę" na dole listy

## Fake data
- 20 ofert do wyświetlenia w liście: "Stolik dziecięcy", "Zestaw klocki", "Rower 16'", "Książka bajkowa", "Zabawka pluszowa", "Rower 12'", "Desk child", "Educational set", "Toy collection", "Baby gear", "Desk child v2", "Educational set v2", "Toy collection v2", "Baby gear v2", "Rower 16' v2", "Książka bajkowa v2", "Zabawka pluszowa v2", "Stolik dziecięcy v2", "Zestaw klocki v2"

## Nawigacja
- Swipe w lewo/prawo na ofertę → akcja (oddaj/weź)
- Tap w ofertę → szczegóły oferty bottom sheet
- Tap w filtr → zastosuj filtr i odśwież listę
- Tap w przyciel "+ Dodaj ofertę" → otwórz ekran dodawania oferty

## Gesty i mikrointerakcje
- Swipe w lewo/prawo na ofertę → akcja (oddaj/weź)
- Tap w ofertę → szczegóły oferty bottom sheet w 300ms
- Tap w filtr → zastosuj filtr i odśwież listę
- Pull-to-refresh: przewiń na górę i puszczć odświeżenie listy

## Sposób podpięcia do preview
HomePreviewShell pokazuje uproszczoną listę ofert z filtrem u góry do testowania tapów i scrollowania.

## Kryteria akceptacji
- [ ] pionowa lista ofert zajmuje większość ekranu
- [ ] pasek filtrowalny u góry ma wysokość 36px i zawiera ikony kategorii
- [ ] oferty są wyświetlane w kartekach z zdjęciem, tytułem, ceną, stanem
- [ ] przyciel "+ Dodaj ofertę" na dole listy jest aktywny
- [ ] design wygląda równo w orientacjach portrait i landscape
- [ ] przewijanie listy jest płynne (60fps)
- [ ] filtr po tapie powoduje odświeżenie listy z odpowiednimi ofertami
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
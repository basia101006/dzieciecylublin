# Home Variant I - Category Carousel with Priority

## Cel wariantu
Obrotowy carousel kategorii - użytkownik może przewinąć wszystkie kategorie w lewo lub w prawo. Platforma Sprzedażowa jako pierwszy element carouselu (pozycja 0, główna).

## Opisowa nazwa wariantu
Category Carousel with Priority

## Dlaczego pasuje do tej apki
Carousel jest angażujący wizualnie i pozwala na prześwietlenie wszystkich 10 kategorii w zabawczy sposób. Dla aplikacji dziecięcej, gdzie użytkownicy (Mamy) chętniej eksplorują nawigację, carousel daje przyjemność z przeglądania. Platforma Sprzedażowa jako pierwszy elementcarouselu natychmiast komunikuje, że to jest główna funkcjonalność aplikacji.

## Archetyp
Carousel / Rotating

## Gęstość
Średnia - 3-4 kategorie widać naraz, reszta do przewijania. Użytkownik nie jest przytłoczony wszystkim naraz, ale ma możliwość przejrzenia wszystkich kategorii.

## Pierwszy fokus wzroku
Platforma Sprzedażowa jako pierwszy element carouselu (pozycja 0, lewa strona, wyróżniona).

## Główne CTA
"+ Dodaj rzecz" pojawia się w konfiguracji aktywnej kategorii - po przewróceniu karty kategorii, przyciel staje się aktywny lub pojawia się pod aktywną kartą.

## Visual direction
Animacja obracania się karty, efekt głębi, strzałki navigacyjne po bokach carouselu, progress bar na górze pokazujący numer karty z całkowitej liczby 10.

## ThemeData notes
- Karuzeł z cieniowaniem, aktywna kategoria wyróżniona, reszta przezroczysta
- Dinamyczne kolory berdasarkan aktywnej karty w carouselu
- Strzałki navigacyjne widoczne przy hovering lub jako stały element na bokach

## Paleta kolorów
- Tło carouselu: #FFFFFF lub #FAFAFA
- Aktywna kategoria w carouselu: wyróżniony kolor (główny brąz #5D4037 lub inny akcentowy kolor)
- Nieaktywne kategorie w carouselu: przezroczyste lub cieńsze kolory (opacity 0.5)
- Strzałki navigacyjne: #5D4037 (brązowe) lub #757575 (neutralne)
- "+ Dodaj rzecz": #5D4037 (brązowy), pojawia się po aktywnej kategorii
- Progress bar: #5D4037

## Typografia
- Nazwa kategorii w carouselze: 18px, FontWeight.bold, na środku każdej karty
- Numer karty (progress): 12px, #757575, górny róg carouselu

## Komponenty i spacing
- Karusel: wysokość 200px, szerokość: full screen width
- Każda karta w carouselze: wysokość pełna carouselu, szerokość ok. 25% (dla 4 kart wizualnych naraz)
- Margines między kartami w carouselze: 8px
- "+ Dodaj rzecz": pojawia się po aktywnej karcie, position zmienny w zależności od położenia karty
- Progress bar: wysokość 4px, na samej górze ekranu, szerokość: 100% width, aktualizuje się przy każdym swipe

## Kształty, głębia i motion
- Border radius: 16px dla kart w carouselze (okrąglone rogi, przypominające karty indeksowe)
- Box shadow: elevation 2 dla nieaktywnych kart, elevation 4 dla aktywnej karty
- Motion:
  - Obracanie karty 400ms przy swipe lewo/prawo (3D rotation around Y axis)
  - Progress bar fill animation przy przewijaniu (animacja wypełniania procentowego)
  - Scale animation 0.95→1.0 na "+ Dodaj rzecz" przy najechaniu
  - Fade-in nowych kategorii przy ładowaniu (200ms)

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel pojawiający się po aktywnej karcie:
- Pojawienie się: fade-in 300ms przy zmianie aktywnej karty w carouselu
- Kolor tła: #5D4037 (brązowy)
- Kolor tekstu: Colors.white
- FontSize: 18, FontWeight.bold
- Shape: BorderRadius.circular(24) lub przyciel typu "pill"
- Pozycja: po prawej stronie aktywnej karty lub na środku dołu (zależnie od implementacji)
- Animacja: pojawienie się przy zmianie karty, scale 0.95→1.0 przy najechaniu

## Informacje zostawione na Home
- Carousel kategorii (Platforma Sprzedażowa jako pierwszy element, lewa strona)
- Progress bar na górze pokazujący numer karty z 10
- Może być pokazany podgląd ofert dla aktywnej kategorii (lub stan pusty)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po przewróceniu karty → ekran ofert dla wybranej kategorii
- Szczegóły oferty na ekranie szczegółowym
- Bottom sheet z informacją o nowej ofercie lub polecanym przedmiocie

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_i.dart
lib/features/home/ui/widgets/category_carousel.dart (nowy widget carousel kategorii)
lib/features/home/ui/widgets/carousel_navigation_arrows.dart (strzałki nawigacyjne)
lib/features/home/ui/widgets/carousel_progress_bar.dart (progress bar numeru karty)
```

## Układ ekranu
1. Górna część: Progress bar pokazujący numer karty z 10
2. Środek: Carousel kategorii - Platforma Sprzedażowa jako pierwsza karta (lewa), reszta kart do przewijania w prawo
3. Dol: "+ Dodaj rzecz" pojawia się po aktywnej karcie (położenie zmienne zależne od karty)

## Fake data
- 10 kart w carouselze, każda z unikalnym kolorem akcentowym i nazwą kategorii
- Platforma Sprzedażowa jako karta numer 1 (lewa, aktywna na start)
- Każda karta ma: tytuł kategorii, krótki opis/ikona, numer karty w pasie postępu
- Progress bar na górze: showing "1/10" na start (Platforma Sprzedażowa)
- Przy swipe: aktualizacja numeru w progress barze

## Nawigacja
- Swipe left/right - przewracanie do kolejnej karty kategorii
- Tapping w kartę kategorii → szczegółowy widok ofert dla wybranej kategorii
- Tapping w "+ Dodaj rzecz" → ekran dodawania ogłoszenia (dostępny po aktywnej kategorii)
- Progress bar klikalny - skok do wybranej kategorii (numer 1-10)

## Główny gest i mikrointerakcje
- Primary gesture: Swipe left/right do przewracania carouselu
- Micro-interactions:
  - Obracanie karty 400ms z eased curve (3D rotation around Y axis)
  - Progress bar update przy każdym swipe (animate fill percentage)
  - Scale animation 0.95→1.0 na "+ Dodaj rzecz" przy najechaniu
  - Ripple effect przy tapping w "+ Dodaj rzecz"
  - Fade-in nowych kategorii przy ładowaniu (200ms)
  - Strzałki nawigacyjne pojawiają się przy hovering na bokach carouselu (opcjonalnie)

## Sub-ekrany lub placeholdery
- HomeVariantIScreen (preview carousel)
- Category offers screen po przewróceniu karty
- Add listing screen

## Kryteria akceptacji
- [ ] Carousel kategorii widoczny na ekranie (Platforma Sprzedażowa jako pierwsza karta lewa)
- [ ] Swipe left/right działa płynnie z animacją obracania karty
- [ ] Progress bar na górze aktualizuje się przy każdym swipe (numer karty z 10)
- [ ] "+ Dodaj rzecz" pojawia się po aktywnej karcie w carouselu
- [ ] Animacje obracania karty są płynne (60fps, brak dropped frames)
- [ ] Tapping w kartę otwiera ekran ofert dla wybranej kategorii
- [ ] Layout dostosowuje się do różnych szerokości ekranu (carousel responsive)
- [ ] Tekst i elementy są czytelne
- [ ] Brak błędów flutter analyze
- [ ] Strzałki nawigacyjne pojawiają się przy hovering (opcjonalnie, ale dobrze UX)

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_i.dart`, klasa `HomeVariantIScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantIScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Indeks aktywnej karty i postęp trzymane lokalnie (`StatefulWidget` + `PageController`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: aktywna karta kategorii w carouselu.
- Główne CTA: pill „+ Dodaj rzecz” pojawiający się przy aktywnej karcie.
- Drugorzędne: pasek postępu, sąsiednie karty i strzałki nawigacyjne.
- Do tej samej wagi nie podbijamy: kart w tle ani paska postępu.

## Anti-noise
- Widoczne 3–4 karty naraz — bez gęstej listy wszystkich kategorii.
- Tekst ograniczamy do nazwy kategorii i krótkiego opisu.
- Fokus wspiera aktywna karta i jedno CTA.
- Różnica od pozostałych: poziomy carousel z paskiem postępu.

## Anty-klon
- Różni się od pozostałych przewijaniem carouselu zamiast siatki, listy czy decku.
- Celowo nie robi: pokazywania wszystkich kategorii jednocześnie.
- Gest, który musi działać po implementacji: swipe lewo/prawo zmieniający aktywną kartę.

## Don't make me think
- Pierwsze, co user widzi: karta Platformy Sprzedażowej i postęp 1/10.
- Pierwsze, co ma zrobić: przesunąć carousel lub tapnąć kartę.
- Celowo ukryte poza Home: oferty pozostałych kart, szczegóły, formularz dodawania.
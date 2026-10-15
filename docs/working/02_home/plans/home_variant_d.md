# Home Variant D - Nearby Grid

## Cel wariantu
Pokazać użytkownikowi siatkę ofert uporządkowaną od najbliższej dzielnicy, pozwalającą na szybkie zobaczenie rzeczy w okolicy. Główna wartość to fizyczna bliskość - "co mam w okolicy?".

## Opisowa nazwa wariantu
Nearby Grid

## Dlaczego pasuje do tej apki
Użytkownik chce zobaczyć rzeczy blisko siebie - grid uporządkowany od najbliższej dzielnicy realizuje natychmiastowy potrzebę znalezienia czegoś w okolicy spacerowej z wózkiem.

## Archetyp
Browser / Shopper

## Gęstość
Średnia/wysoka - siatka 2x2 lub 3x3 ofert na ekranie

## Pierwszy fokus wzroku
Lewa górna karta (najbliższa oferta)

## Visual direction
Przestrzenna, "co mam w okolicy?"

## ThemeData notes
Siatka wyraźne obramowanie, spójne spacing, cienie pod kartami, konsekwentna kolejność odległości

## Paleta kolorów
- Tło główne: białe #FFFFFF
- Karty ofert: białe #FFFFFF z łagodnym cieniem
- Aktywny stan: niebieski obramowanie #2196F3
- Tekst primary: ciemny brązowy #333333
- Tekst secondary: szary #666666

## Typografia
- Nagłówek na karcie: Inter Medium 12px
- Cena/opis na karcie: Inter Regular 10px
- Tytuł dzielnicy: Inter Small 10px

## Komponenty i spacing
- Siatka: disposition_grid(children: ..., crossAxisCount: 2)
- Margines między kartami: 8px poziomo i pionowo
- Margines ekranu: 16px po bokach
- Karta oferty: wysokość ograniczone 140px, szerokość pełna z padding 12px

## Kształty, głębię i motion
- Kształt kart: border radius 8px
- Głęboka cień: elevation 2 stałe na kartach
- Motion: pojawianie się kart z animacją scale 0->1 (150ms), hover effect scale 1.03

## Treatment głównego CTA
"Znajdź rzeczy blisko domu" jako tekst pod siatką lub ikona mapy w lewym górnym rogu. Brak FAB na ekranie głównym (akcja "Dodaj ogłoszenie" w innym miejscu nawigacji).

## Informacje zostawione na Home
- Siatka ofert (2x2 lub 3x3)
- Miniatury ofert z zdjęciem, tytułem i ceną
- Tekst "Znajdź rzeczy blisko domu" pod siatką
- Ikona mapy w lewym górnym rogu (opcjonalnie)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełna oferta po tapie w kartę
- Map lokalna z położeniem oferty
- Filtracja po odległości w innym ekranie

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_d.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_grid_card.dart` - pojedyncza karta w siatce
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z body jako GridView.builder z 2x2 lub 3x3 disposition
- Brak aplikbaru (prosty ekran fokusu na siatce)
- Tekst informacyjny "Znajdź rzeczy blisko domu" lub ikona mapy
- Brak FAB (akcja dodawania znajduje się w profilu lub innym ekranie)

## Fake data
- Karta 1: "Czyste buciki, 0 zł, Centrum" (najbliższa)
- Karta 2: "Deska do krojenia, 5 zł, Śródmieście"
- Karta 3: "Wózek spacerowy, oddaj", lewa dolna
- Karta 4: "Zabawka edukacyjna, 12 zł", prawa dolna

## Nawigacja
- Tap w kartę oferty: otwarcie szczegółów oferty
- Pull-to-refresh: odświeżenie siatki ofert (symulacja nowych ofert)
- Ikona mapy: otwarcie mapy lokalnej z zaznaczeniem dzielnicy
- Brak możliwości sortowania na ekranie głównym (tylko odległość)

## Główny gest i mikrointerakcje
- Tap w kartę oferty: powiększenie karty do 105% i otwarcie szczegółów
- Mikrointerakcja: delikatne wibracje przy tapie w kartę
- Animaion: scale 1.0 -> 1.05 przy tocarte karty (100ms)
- Pull-to-refresh: animacja obracającego się indykatora (300ms)

## Sub-ekrany lub placeholdery
- HomeVariantDGridPlaceholder - placeholder siatki podczas ładowania
- HomeVariantDSingleCardPlaceholder - placeholder pojedynczej karty
- HomeVariantDDetailScreen - ek szczegółów oferty po tapie
- HomeVariantDMapScreen - mapa lokalna z podziałem na dzielnice

## Sposób podpięcia do preview
- Wariant D jest wyświetlany w HomePreviewShell jako domyślny layout siatki
- Przełączanie między wariantami przez HomeVariantSwitcher
- Grid items zaimplementowane jako symulowane dane, nie pobierane z API

## Kryteria akceptacji
- [ ] Siatka ofert wyświetla się poprawnie (2x2 lub 3x3)
- [ ] Karty uporządkowane od najbliższej dzielnicy (symulacja)
- [ ] Tap w kartę otwiera szczegóły oferty
- [ ] Pull-to-refresh odświeża siatkę ofert
- [ ] Mikrointerakcja tapu w kartę (powiększenie + wibracja)
- [ ] Animacja pojawiania się kart (scale entrance)
- [ ] Tekst "Znajdź rzeczy blisko domu" widoczny pod siatką
# Home Variant J - Map View

## Cel wariantu
Pokazać użytkownikowi mapę Lublin z rozpropagowanymi punktami ofert, pozwalającą na wizualne poznanie gdzie rzeczy są dostępne w dzielnicach. Główna wartość to lokalizacja przestrzenna - "gdzie one są na mapie?".

## Opisowa nazwa wariantu
Map View

## Dlaczego pasuje do tej apki
Lokalizacja dzieli na dzielnice - mapa wizualna pokazuje gdzie rzeczy są dostępne wizualnie. Użytkownik widzi dystrybucję ofert po dzielnicach od razu, bez czytania list.

## Archetyp
Locator / Map Browser

## Gęstość
Niska - mapa z punktami na niej (nie lista tekstowa)

## Pierwszy fokus wzroku
Mapa Lublin z rozpropagowanymi punktami

## Visual direction
Przestrzenna, lokalizacyjna

## ThemeData notes
Położenie mapy, punkty w kolorach per typ przedmiotu, legenda, czytelne oznaczenia dzielnic

## Paleta kolorów
- Tło mapy: jasny szary #F5F5F5 lub biały #FFFFFF
-Punkty ofert: kolory per kategori (niebieski dla ubrań, zielony dla zabawek, pomarańczowy dla sprzętu)
- Tekst dzielnic: ciemny brązowy #333333
- legenda: szary #555555

## Typografia
- Tytuł "Wybierz dzielnicę": Inter Medium 14px
- Nazwa dzielnicy na mapie: Inter Regular 12px
- Legenda: Inter Small 10px

## Komponenty i spacing
- Componenta mapy: full width ekranu, height 250dp (lub większa przy potrzebie)
- Punkt na mapie: wielkość 8-12dp w zależności od concentracji ofert w dzielnicy
- Margines mapy: 16px po bokach ekranu
- Legenda: height 40dp, padding 8px pionowo

## Kształty, głębię i motion
- Kształt punktów na mapie: kołowe (circle), kolor per kategori
- Motion: fade-in punktów przy ładowaniu mapy, pulse punktów nowych ofert (24h), zoom animacja przy pinche

## Treatment głównego CTA
"Obejrzyj mapę dzielnic" jako przycisk akcji na górze lub ikona mapy w lewym górnym rogu. Primary CTA to przełączenie między widem mapy a listą ofert. Może też być przycisk "Pokać mapę" który pojawia się przy zoomie.

## Informacje zostawione na Home
- Mapa Lublin z rozpropagowanymi punktami ofert po dzielnicach
- Legenda po lewej stronie lub dole (typy ofert: ubrania, zabawki, sprzęt)
- Tytuł "Wybierz dzielnicę" lub tekst pod mapą
- Brak listy tekstowej ofert (tylko wizualna mapa z punktami)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełna oferta po tapie w punkt na mapie
- Szczegóły oferty w panelu bocznym lub odd ekranie
- Możliwość filtrowania punktów po kategorii na mapie
- Panel wybierania dzielnicy jako bottom sheet

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_j.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_map.dart` - komponent mapy
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z body jako Stack lub CustomPaint z mapą Lublina
- Punkty ofert jakoCircleAvatar lub CustomContainer w miejscach na mapie
- Legenda po lewej stronie ekranu (stałe) lub dole (przy przewijaniu)
- Tytuł "Dziecięcy Lublin" lub "Wybierz dzielnicę" na samej górze
- Brak FAB (akcja mapy to przełączenie widoku lub wybór dzielnicy)

## Fake data
- Mapa Lublin (symulacja - prostokąt lub uproszczony kontur)
- Punkt 1: Centrum - niebieski (ubrania), 5 ofert
- Punkt 2: Śródmieście - zielony (zabawki), 3 oferty
- Punkt 3: Wrightów - pomarańczowy (sprzęt), 1 oferta
- Punkt 4: Center - niebieski (ubrania), 2 oferty (duplikat symulacji)
- Legenda: "Ubrania (niebieski)", "Zabawki (zielony)", "Sprzęt (pomarańczowy)"

## Nawigacja
- Tap w punkt na mapie: otwarcie szczegółów oferty lub powiększenie mapy wokół punktu
- Pinch zoom: powiększenie/mapie i przesuwanie
- Ikona mapy w navbarze: przełączenie między widem mapy a listą ofert
- Back button: powrót do poprzedniego widoku (mapa <-> lista)
- Bottom sheet wybierający dzielnicę: po tapie w legendę lub obszar mapy bez punktu

## Główny gest i mikrointerakcje
- Tap w punkt na mapie: powiększenie mapy wokół punktu (animate 200ms) lub otwarcie szczegółów
- Pinch zoom / spread: powiększanie i pomniejszanie mapy
- Mikrointerakcja: delikatne pulsing punktu nowej oferty (2s cykl), zmiana koloru przy hover
- Animaion: fade-in punktów przy ładowaniu mapy (200ms), pulse nowych ofert

## Sub-ekrany lub placeholdery
- HomeVariantJMapPlaceholder - placeholder komponentu mapy gdy dane ładowane
- HomeVariantJSinglePointPlaceholder - placeholder pojedynczego punktu na mapie
- HomeVariantJDetailScreen - ek szczegółów oferty
- HomeVariantJLegendPanel - panel legendy typów ofert

## Sposób podpięcia do preview
- Wariant J jest wyświetlany w HomePreviewShell jako komponent mapy
- Przełączanie między wariantami przez HomeVariantSwitcher
- Map zadeklarowana jako stan wirtualny (punkty symulowane na stałe położeniach), nie jest to mapa dynamiczna z API

## Kryteria akceptacji
- [ ] Mapa Lublin wyświetla się poprawnie jako tło/komponent
- [ ] Punkty ofert rozpropagowane na mapie po dzielnicach (min. 3-4 punkty)
- [ ] Punkty w kolorach per typ przedmiotu (według legendy)
- [ ] Legenda widoczna i czytelna (typy: ubrania, zabawki, sprzęt)
- [ ] Tap w punkt na mapie otwiera szczegóły oferty lub powiększa mapę
- [ ] Pinch zoom działa płynnie (powiększanie/pomniejszanie mapy)
- [ ] Mikrointerakcja pulsing dla nowych ofert (2s cykl)
- [ ] Przełączanie mapa <-> lista przez ikonę/mapę w navbarze
- [ ] Bottom sheet wyboru dzielnicy po tapie w legendę
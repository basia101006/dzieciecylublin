# Home Variant B - District Carousel

## Cel wariantu
Pokazać użytkownikowi dostępne dzielnice od razu przy wejściu na Home, umożliwiając szybki wybór lokalizacji przed przeglądaniem ofert. Główna wartość to natychmiastowe odpowiedzenie na pytanie "która dzielnica ma coś ciekawego?".

## Opisowa nazwa wariantu
District Carousel

## Dlaczego pasuje do tej apki
Kluczowa cecha apki to podział na dzielnice - carousel natychmiast pokazuje które dzielnice mają coś ciekawego. Użytkownik nie musi szukać opcji wyboru dzielnicy - widzi ją od razu.

## Archetyp
Local Explorer

## Gęstość
Średnia - po 3-4 dzielnice z wyróżnieniami na ekranie

## Pierwszy fokus wzroku
Tytuł dzielnicy + liczba dostępnych przedmiotów

## Visual direction
Mapa wgląd, "która dzielnica blisko mnie?"

## ThemeData notes
Strefa kolorystyczne per dzielnica (niebieski, zielony, pomarańczowy itd), spójna typografia, jasne tło

## Paleta kolorów
- Tło główne: jasny niebieski gradient lub jednolity
- Aktywny district: niebieski #2196F3
- Nieaktywny district: szary claro #E0E0E0
- Tekst primary: ciemny brązowy #333333

## Typografia
- Tytuł dzielnicy: Inter SemiBold 16px
- Liczba ofert: Inter Regular 12px
- Przyciski: Inter Medium 14px

## Komponenty i spacing
- Element district: 72x48 dp z padding 12px po bokach
- Margines między elementami district: 8px
- Kształt: lekko zaokrąglone kąty 8px

## Kształty, głębię i motion
- Kształt elementu district: border radius 8px
- Efekt hover/selekcji: lekka zmiana cienia i wypełnienia kolorem
- Motion: slide-in animation przy pojawianiu się carousel, scalable selection effect

## Treatment głównego CTA
Primary CTA: "Wybierz dzielnicę" na samej górze ekranu, lub tap w wybrany district > pokazanie ofert z tej dzielnicy. Secondary: ikona lupy do wyszukiwania.

## Informacje zostawione na Home
- Carousel districtów (3-4 elementy)
- Tekst "Wybierz dzielnicę" jako etykieta
- Mikroikona mapy obok wyboru dzielnicy

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełna lista ofert po wybraniu dzielnicy
- Filtracja po dzielnicy w innym ekranie
- Mapa lokalna dzielnicy jako oddzielny ekran

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_b.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_district_item.dart` - element district w carousel
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z AppBar z tytułem "Dziecięcy Lublin"
- CarouselView.builder z elementami district pod przyciskiem AppBar
- Lista ofert pod carouselem (po wybraniu dzielnicy)
- Brak FAB na tym ekranie (akcja odbywa się po wyborze dzielnicy)

## Fake data
- District 1: "Centrum" - 12 dostępnych ofert
- District 2: "Śródmieście" - 8 dostępnych ofert
- District 3: "Wrightów" - 5 dostępnych ofert
- District 4: "Centrum" - 3 dostępne oferty (możliwość duplikatów w symulacji)

## Nawigacja
- Tap w district w carousel: przełączenie do trybu ofert z wybranej dzielnicy
- Swipe lewo/prawo w carousel: zmiana aktywnego districtu
- Pull-to-refresh odświeżenie ofert dla wybranej dzielnicy
- Back button lub ikona "Powrót" powrót do carousel districtów

## Główny gest i mikrointerakcje
- Tap w district element: aktywacja i pokazanie ofert
- Swipe lewo/prawo w carousel: zmiana aktywnego districtu z animacją
- Mikrointerakcja: delikatne powiększenie przy toucherze (scale 1.05)
- Animation: 250ms slide when changing active district

## Sub-ekrany lub placeholdery
- HomeVariantBDistrictCarouselPlaceholder - placeholder carousel districtów
- HomeVariantBOfferListPlaceholder - placeholder listy ofert dla dzielnicy
- HomeVariantBDetailScreen - szczegóły oferty po tapie

## Sposób podpięcia do preview
- Wariant B jest wyświetlany w HomePreviewShell po domyślnym lub przy wyborze "District Carousel" ze switchera
- Przełączanie między wariantami przez HomeVariantSwitcher
- District items implemented jako część routingu wariantu

## Kryteria akceptacji
- [ ] Carousel districtów zawiera minimum 3 dzielnice
- [ ] Tap w district aktywuje wyświetlanie ofert z tej dzielnicy
- [ ] Animacja zmiany districtu jest płynna (250ms max)
- [ ] Wybrana dzielnica jest wyraźnie wyróżniona wizualnie
- [ ] Powrót do carousel po zamknięciu listy ofert działa płynnie
- [ ] Pull-to-refresh odświeża oferty dla aktualnie wybranej dzielnicy
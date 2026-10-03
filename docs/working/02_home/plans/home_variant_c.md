Home Variant C - District Explorer

## Cel wariantu
Location-first discovery - dzielnica jest glowna nawigacja. User mysli co jest w mojej dzielnicy / obok mnie, nie wszystko naraz.

## Nazwa opisowa
District Explorer

## Dlaczego pasuje do Dzieciecy Lublin
Dzielnica to #1 filtr w tej apce (IDEA: podzial na dzielnice). To unikalny differentiator vs OLX/Vinted/FB.

## Archetyp, gestosc, pierwszy fokus
- Archetyp: Location-first discovery (Airbnb map, Uber, local apps)
- Gestosc: Srednia - gorna polowa: district picker (lista/pills/mapa), dolna: lista ogloszen z tej dzielnicy
- Pierwszy fokus wzroku: District picker (occupies ~40% ekranu) - duze, czytelne nazwy dzielnic z licznikami ogloszen

## Glowne CTA
Kontekstowy FAB - pojawia sie TYLKO gdy user przeglada wlasna dzielnic: Dodaj tutaj (z nazwa dzielnicy). W innych dzielnicach: outline Zobacz moja dzielnice.

## Visual Direction
Pastelowe, mapowe accenty. District pills z pastelowym fill + ikona mapy. Lista ogloszen kompaktowa (jak wariant B ale 1 kolumna). Tlo subtelna pastelowa mapa Lublina (watermark).

## ThemeData Notes
- ColorScheme: Zielonkawy primary #A8D5BA (mint), district pills uzywaja primaryContainer/onPrimaryContainer
- Typography: GoogleFonts.poppins (display) + GoogleFonts.manrope (body)
- BorderRadius: 20 pills, 16 karty listy
- Spacing: Base 12px, district picker padding 16, lista item gap 8
- Elevation: Pills z container color, lista z surfaceContainer

## Paleta kolorow (Light Mode)
Primary: #A8D5BA (District pills active, kontekstowy FAB, map accents)
PrimaryContainer: #E8F5E9 (District pills bg, FAB container)
Surface: #FAFAFA (Tlo ekranu)
SurfaceContainer: #FFFFFF (Lista ogloszen)
SurfaceContainerHighest: #F5F5F5 (District picker bg)
OutlineVariant: #E0E0E0 (Dividers)
OnSurface: #1C1C1C (Tekst glowny)
OnSurfaceVariant: #616161 (Tekst drugorzedny)
Error: #C62828 (Bledy inline)

## Typografia
Display (App title): Poppins 24 w700 1.2
District Pill Label: Poppins 13 w600 1.2
Listing Title: Manrope 16 w600 1.3
Listing Price: Manrope 16 w700 1.2
Listing District/Time: Manrope 12 w400 1.4
FAB Label: Poppins 14 w600 1.2

## Komponenty i Spacing
- DistrictPickerPills: Horizontal scrollable pills z licznikami, sticky na gorze listy
- ListingRowCompact: Thumbnail 60x60 left, title+price right, district+time bottom
- ContextualFAB: Zmienia label/style w zaleznosci od wybranej dzielnicy (wlasna vs obca)
- DistrictPickerBottomSheet: Pelna lista 16 dzielnic z licznikami, opcjonalnie mapa
- SkeletonRow: Shimmer placeholder dla compact row
- EmptyState: Ilustracja + Brak ogloszen w [Dzielnica] + CTA Sprawdz inna dzielnice

## Ksztalty, Glebia, Motion
- BorderRadius: 20 (pills), 16 (row container), 28 (FAB)
- Glebia: Pills elevation via primaryContainer, lista flat
- Motion: Horizontal swipe miedzy dzielnicami (300ms, easeOutCubic), FAB morph przy zmienie dzielnicy, staggered list reveal 60ms/item, pull-to-refresh

## Treatment Glownego CTA
Kontekstowy FAB: bottom-right, zmienia sie dynamicznie. Wlasna dzielnica: filled Dodaj tutaj - [Dzielnica]. Obca dzielnica: outline Zobacz moja dzielnice. HeavyImpact haptic.

## Informacje na Home
- District picker (glowny element): nazwa dzielnicy + licznik ogloszen
- Lista ogloszen: thumbnail, tytul, cena, dzielnica, czas
- Tylko ogloszenia z wybranej dzielnicy

## Informacje na Sub-ekrany / Bottom Sheety
- ListingDetailScreen (wspolny)
- CreateListingScreen (wspolny) - z pre-wypelniona dzielnica
- DistrictPickerBottomSheet - rozwiniety z mapa/lista wszystkich 16 dzielnic z licznikami

## Struktura Plikow (sandbox)
lib/features/home/ui/temporary_widgets/variants/
theme/theme_c.dart
home_variant_c.dart
widgets/
district_picker_pills.dart
listing_row_compact.dart
contextual_fab.dart
district_picker_bottom_sheet.dart
empty_state.dart
listing_skeleton_row.dart
data/
fake_listings.dart
lublin_districts.dart

## Układ Ekranu (Wireframe Text)
Header: Dzieciecy Lublin + avatar
DistrictPickerPills (sticky, ~40% height):
[Srodmiescie 12] [Wieniawa 8] [Czechow 5] [Bronowice 3] ...
Lista ogloszen (ScrollView):
[Thumb] Body z kapturem, roz. 62    35 zl
        Srodmiescie  *  12 min pieszo
[Thumb] Wozek 3w1 Lionelo            0 zl
        Wieniawa     *  5 min pieszo
...
FAB (kontekstowy): Dodaj tutaj - Srodmiescie / Zobacz moja dzielnice

## Fake Data
- 30+ ogloszen z przypisanymi dzielnicami
- Liczniki na pills: dynamiczne na podstawie fake data
- 16 dzielnic Lublin z koordynatami (dla mapy w bottom sheet)

## Nawigacja
- Tap pill dzielnicy -> natychmiastowa zamiana listy + horizontal swipe animacja
- Swipe lewo/prawo na picker -> zmiana dzielnicy
- Tap wiersz -> ListingDetailScreen
- FAB -> CreateListingScreen (pre-filled district) LUB scroll do wlasnej dzielnicy
- DistrictPickerBottomSheet (tap rozwiniety picker) -> wybor innej dzielnicy
- Profil -> ProfileScreen

## Glowny Gest i Mikrointerakcje
- Tap pill / horizontal swipe -> zmiana dzielnicy (300ms animated)
- Pionowy scroll lista + tap -> detal
- Pull-to-refresh (tylko lista)
- Haptics: lightImpact (tap pill), mediumImpact (tap wiersz), heavyImpact (FAB)
- Squish: 0.95 scale na press (pill, wiersz, FAB)
- FAB morph animation przy zmienie dzielnicy

## Sub-ekrany / Placeholdery
1. ListingDetailScreen
2. CreateListingScreen
3. DistrictPickerBottomSheet (z mapa opcjonalna)

## Podpiecie do Preview
PreviewVariant(label: C: District Explorer, builder: (_) => const HomeVariantCScreen()),

## Kryteria Akceptacji
- District pills scrolluja poziomo, tap zmienia liste natychmiast
- Horizontal swipe miedzy dzielnicami dziala
- Liczniki na pills sie zgadzaja z fake data
- Kontekstowy FAB zmienia label/style w zaleznosci od dzielnicy
- Lista ogloszen filtruje sie poprawnie
- Hero animation zdjecie->detal
- Pull-to-refresh na liscie
- Skeleton loading
- Empty state z cta do innej dzielnicy
- Haptics na wszystkie interakcje

## Hierarchy Contract
1. Najwazniejsze: District picker (pills z licznikami) - to glowna nawigacja, 40% ekranu
2. Glowne CTA: Kontekstowy FAB - dynamiczny, zawsze widoczny, heavyImpact
3. Drugorzedne: Lista ogloszen (tresc), header
4. Czego styl nie moze podbic: District picker musi byc najbardziej widocznym elementem na gorze. FAB nie moze byc ukryty. Lista nie moze zaslonic picker (sticky).

## Anti-Noise
- Brak globalnego feedu wszystko - tylko wybrana dzielnica
- Brak gridu, brak kart hero
- Sortowanie domyslne: najblizej mnie (GPS opcjonalnie)
- Brak bottom nav
- Brak chat-style

## Anti-Klon
Cecha | Wariant C | Inne warianty
Layout | Split: picker + list | ListView (A), Grid (B), Stack (D), Bubbles (E)
Gestosc | Srednia | Niska (A), Wysoka (B), Ekstremalnie niska (D), Srednia (E)
Glowny gest | Tap district + swipe | Scroll + tap (A,B), Swipe L/R/U (D), Tap bubble (E)
CTA | Kontekstowy FAB | FAB (A), Header + (B), Swipe actions (D), Composer bar (E)
District filter | Glowny element (40%) | Chip bar (A), Dropdown (B), Minimal pill (D), Segmented (E)

Gest do zaimplementowania: Tap pill / horizontal swipe -> zmiana dzielnicy (animated list swap) + pionowy scroll lista.

## Don't Make Me Think
- Pierwszy widok: Duze nazwy dzielnic z licznikami - user od razu widzi co w okolicy
- Pierwsza akcja: Tap na swoja dzielnice (lub swipe) -> widzi ogloszenia -> tap na wiersz
- Celowo ukryte poza Home: Ogloszenia z innych dzielnic (dopiero po wybraniu), opis, metryczki, mapa, czat - wszystko w ListingDetailScreen. Globalny feed nie istnieje.

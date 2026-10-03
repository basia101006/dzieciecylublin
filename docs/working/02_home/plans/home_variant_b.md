Home Variant B - Dense Grid

## Cel wariantu
Grid kafelkowy (OLX/Vinted style) - wysoka gestosc informacji, szybkie skanowanie 20+ rzeczy na minucie. Efektýwnosc na pierwszym miejscu.

## Nazwa opisowa
Dense Grid

## Dlaczego pasuje do Dzieciecy Lublin
Mamki sa zajete - chca zeskanowac duzo ogloszen w krotkim czasie. Grid daje gestosc przy zachowaniu wizualnosci (zdjecie w kafelce).

## Archetyp, gestosc, pierwszy fokus
- Archetyp: Marketplace grid (OLX, Vinted, Allegro)
- Gestosc: Wysoka - 2 kolumny na telefonie, 3-4 na tablecie, kafelki 1:1
- Pierwszy fokus wzroku: Miniatura zdjecia (60x60 w kafelce) + tytul (2 linie) + cena (bold)

## Glowne CTA
Header action - ikona + w AppBar/headerze (prawo), filled style, mediumImpact haptic, 0.96 squish

## Visual Direction
Pastelowe tlo, kafelki surfaceContainer z cienkim outline (1px outlineVariant), mniejsze zaokraglenia (16px), kompaktowy spacing (8-12px). Czytelna hierarchia: zdjecie > cena > tytul > dzielnica.

## ThemeData Notes
- ColorScheme: Muted primary #D4A5A5 (dusty rose), CardTheme z surfaceContainer
- Typography: GoogleFonts.dmSans (display) + GoogleFonts.inter (body)
- BorderRadius: 16 default, 12 kafelki
- Spacing: Base 8px, grid crossAxisSpacing 8, mainAxisSpacing 12
- Elevation: Kafelki z outline, brak shadow, elevation via surfaceContainer

## Paleta kolorow (Light Mode)
Primary: #D4A5A5 (Header actions, active filter, links)
PrimaryContainer: #FCE4EC (Selected filter bg, header bg)
Surface: #FAFAFA (Tlo ekranu)
SurfaceContainer: #FFFFFF (Kafelki)
OutlineVariant: #E0E0E0 (Kafelka border, divider)
OnSurface: #1C1C1C (Tekst glowny)
OnSurfaceVariant: #616161 (Tekst drugorzedny - dzielnica, kategoria)
Error: #C62828 (Bledy inline)

## Typografia
Display (App title): DMSans 24 w700 1.2
Headline (Listing title): DMSans 14 w600 1.3 (max 2 lines)
Body (Price): Inter 14 w700 1.2
Label (District/Category): Inter 11 w500 1.2
Caption (Time): Inter 10 w400 1.3

## Komponenty i Spacing
- ListingGridTile: Image 1:1 (cached), title 2 lines, price bold, district icon+name (small)
- DistrictFilterDropdown: Header dropdown z ikona mapy + nazwa dzielnicy, expandable sheet
- HeaderActions: Leading: district filter, Trailing: + (create), sort/filter icon
- SkeletonGridTile: Shimmer placeholder 1:1 aspect ratio
- EmptyState: Compact - ikona + tekst + CTA

## Ksztalty, Glebia, Motion
- BorderRadius: 16 (kafelki), 12 (chipy w dropdown), 24 (header actions)
- Glebia: Outline-based (1px), surface layering 2 poziomy
- Motion: Staggered grid entrance 50ms/item, tap scale 0.96, pull-to-refresh, dropdown slide 200ms

## Treatment Glownego CTA
Header + button: filled style, primary color, 40x40 touch target, mediumImpact, tooltip Dodaj ogloszenie, semanticLabel Dodaj ogloszenie

## Informacje na Home
- Miniatura zdjecia, tytul (2 linie), cena (bold), dzielnica (ikona + nazwa), kategoria (opcjonalnie)
- Tylko najwazniejsze do szybkiej decyzji

## Informacje na Sub-ekrany / Bottom Sheety
- ListingDetailScreen: Pelne zdjecia, opis, stan, metryczki, mapa, czat
- CreateListingScreen: Multi-step form
- FilterBottomSheet: Kategoria, stan, cena max, sortowanie (z header dropdown)

## Struktura Plikow (sandbox)
lib/features/home/ui/temporary_widgets/variants/
theme/theme_b.dart
home_variant_b.dart
widgets/
district_filter_dropdown.dart
listing_card_grid.dart
home_header.dart
empty_state.dart
listing_skeleton_grid.dart
data/
fake_listings.dart
lublin_districts.dart

## Układ Ekranu (Wireframe Text)
Header: [DistrictDropdown v] Dzieciecy Lublin [Sort] [+]
GridView: 2 kolumny
[Img] [Img]
Title     Title
35 zl     0 zl
Dzielnica Dzielnica
[Img] [Img]
...

## Fake Data
- 30+ ogloszen: te same co wariant A
- Grid layout pokazuje wiecej na ekranie

## Nawigacja
- Tap kafelka -> ListingDetailScreen (Hero animation zdjecie)
- Header + -> CreateListingScreen
- District dropdown -> FilterBottomSheet (z district picker)
- Sort/filter icon -> FilterBottomSheet
- Profil -> ProfileScreen

## Glowny Gest i Mikrointerakcje
- Pionowy scroll GridView + tap -> detal
- Pull-to-refresh
- Staggered grid reveal: 50ms delay/item
- Haptics: lightImpact (tap kafelka), mediumImpact (header +)
- Squish: 0.96 scale na press (kafelka, header actions)

## Sub-ekrany / Placeholdery
1. ListingDetailScreen - full-screen hero + szczegoly + czat
2. CreateListingScreen - multi-step form
3. FilterBottomSheet - kategoria, stan, cena, sort, dzielnica

## Podpiecie do Preview
PreviewVariant(label: B: Dense Grid, builder: (_) => const HomeVariantBScreen()),

## Kryteria Akceptacji
- Grid scrolluje plynnie 60fps z 30+ kafelkami
- Header dropdown dzielnicy dziala, filtruje liste
- Header + otwiera CreateListingScreen
- Hero animation zdjecie->detal
- Pull-to-refresh dziala
- Skeleton grid loading
- Empty state
- Haptics na tap kafelka i header actions
- Squish na press

## Hierarchy Contract
1. Najwazniejsze: Grid kafelkowy (tresc) - zajmuje cala przestrzen
2. Glowne CTA: Header + (prawo) - filled, primary, zawsze dostepny
3. Drugorzedne: District dropdown (lewo), sort/filter icon (srodek-prawo)
4. Czego styl nie moze podbic: Grid musi byc dominujacym elementem. Header actions nie moga zaslonic kafelki. Cena musi byc najbardziej widoczna w kafelce (bold).

## Anti-Noise
- Brak opisow w kafelce - tylko tytul, cena, dzielnica
- Brak statystyk, brak promowanych
- District filter jako dropdown (nie chip bar, nie modal pelnoekranowy)
- Brak FAB
- Brak swipe akcji
- Brak bottom nav

## Anti-Klon
Cecha | Wariant B | Inne warianty
Layout | GridView 2-col | ListView (A), Split (C), Stack (D), Bubbles (E)
Gestosc | Wysoka | Niska (A), Srednia (C,E), Ekstremalnie niska (D)
Glowny gest | Scroll + tap | Scroll + tap (A), Tap district + swipe (C), Swipe L/R/U (D), Tap bubble (E)
CTA | Header + | FAB (A), Kontekstowy FAB (C), Swipe actions (D), Composer bar (E)
District filter | Header dropdown | Chip bar (A), Glowny element (C), Minimal pill (D), Segmented (E)

Gest do zaimplementowania: Pionowy scroll GridView + tap na kafelke (Hero navigation) + header dropdown tap.

## Don't Make Me Think
- Pierwszy widok: Grid kafelkowy - od razu widac zdjecia, ceny, dzielnice
- Pierwsza akcja: Tap na kafelke (szczegoly) LUB Header + (dodaj)
- Celowo ukryte poza Home: Opis, stan, metryczki, mapa, profil sprzedajacej, historia - wszystko w ListingDetailScreen. Zaawansowane filtry w FilterBottomSheet.

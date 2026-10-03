Home Variant A - Visual Feed

## Cel wariantu
Feed wizualny (Instagram/Pinterest style) - duze zdjecia, browsing przez ogladanie. Uzytkownica decyduje wzrokowo w sekundzie.

## Nazwa opisowa
Visual Feed

## Dlaczego pasuje do Dzieciecy Lublin
Mamki decyduja na podstawie zdjecia ubrania/zabawki. Feed daje przegladaj i odkrywaj vibe, naturalny dla mobile. Dzielnica jako kontekst (badge), nie jako gate.

## Archetyp, gestosc, pierwszy fokus
- Archetyp: Content feed (Instagram, Pinterest)
- Gestosc: Niska - 1 karta na ekran (telefon), zdjecie 16:9/4:3
- Pierwszy fokus wzroku: Zdjecie na karcie (hero image) - 60-70% wysokosci karty

## Glowne CTA
FAB prawy dol: Icons.add_photo_alternate_outlined, pastelowy fill, tooltip Dodaj ogloszenie

## Visual Direction
Pastelowe, miekkie tlo, duze zaokraglenia (24-28px), subtelne cienie przez elevation via surface color, breathing room. Zero szumu.

## ThemeData Notes
- ColorScheme: Pastelowy primary #F5C6A5 (peach), surfaceContainerHighest dla kart
- Typography: GoogleFonts.quicksand (display, w800) + GoogleFonts.nunito (body, w400)
- BorderRadius: 24 default dla kart, 16 dla chipow
- Spacing: Base 16px, karta margin 16, padding 16
- Elevation: Via surface layering (base #FAFAFA -> card #FFFFFF -> floating #F5F5F5), bez drop shadows

## Paleta kolorow (Light Mode)
Primary: #F5C6A5 (FAB, active chips, linki)
PrimaryContainer: #FFF3E0 (FAB container, selected chip bg)
Surface: #FAFAFA (Tlo ekranu)
SurfaceContainerHighest: #FFFFFF (Karty ogloszen)
OutlineVariant: #E0E0E0 (Divider, chip borders)
OnSurface: #1C1C1C (Tekst glowny)
OnSurfaceVariant: #616161 (Tekst drugorzedny - dzielnica, czas)
Error: #C62828 (Bledy inline)

## Typografia
Display (App title): Quicksand 28 w800 1.2
Headline (Listing title): Quicksand 18 w700 1.3
Body (Description snippet): Nunito 14 w400 1.5
Label (District chip): Nunito 12 w600 1.2
Caption (Time/Distance): Nunito 11 w400 1.3

## Komponenty i Spacing
- ListingCard: Hero image (16:9), title + price row, district chip, time/distance row
- DistrictChipBar: Horizontal scrollable chips, sticky pod headerem
- HomeFAB: 56x56, bottom-right 16px margin, squish 0.92, heavyImpact
- SkeletonCard: Shimmer placeholder matching card structure
- EmptyState: SVG illustration + Nie ma ogloszen w tej dzielnicy + CTA Dodaj pierwsze

## Ksztalty, Glebia, Motion
- BorderRadius: 24 (karty), 16 (chipy), 28 (FAB)
- Glebia: Surface layering (3 poziomy), brak box-shadow
- Motion: Staggered entrance 80ms/item, Hero animation zdjecie->detal (300ms, easeOutCubic), FAB scale 0.92 press, pull-to-refresh 200ms

## Treatment Glownego CTA
FAB: pastelowy primary fill, white icon, 56dp, bottom-right safe area inset, heavyImpact haptic, tooltip, semanticLabel: Dodaj ogloszenie

## Informacje na Home
- Zdjecie, tytul, cena/za darmo, dzielnica (chip), czas/dystans
- Tylko: co, ile, gdzie, kiedy

## Informacje na Sub-ekrany / Bottom Sheety
- ListingDetailScreen: Pelne zdjecia (galeria), opis, stan, metryczki, mapa punktu odbioru, czat z sprzedajaca
- CreateListingScreen: Multi-step (zdjecia->kategoria->dzielnica->opis->cena->publikuj)
- DistrictPickerBottomSheet (z chip bar tap): Wszystkie 16 dzielnic z licznikami

## Struktura Plikow (sandbox)
lib/features/home/ui/temporary_widgets/variants/
theme/theme_a.dart
home_variant_a.dart
widgets/
district_filter_chip_bar.dart
listing_card_feed.dart
home_fab.dart
home_header.dart
empty_state.dart
listing_skeleton_feed.dart
data/
fake_listings.dart
lublin_districts.dart

## Układ Ekranu (Wireframe Text)
Header: Dzieciecy Lublin + avatar + notifications
Sticky DistrictChipBar: [Srodmiescie] [Wieniawa] [Czechow] ...
ListView: ListingCard (hero image 16:9, title, price, district chip, time/distance)
FAB: bottom-right +

## Fake Data
- 30+ ogloszen: realistyczne tytuly, ceny (0/35/120/250 zl), 16 dzielnic, kategorie (ubrania, zabawki, sprzet, dom)
- Zdjecia: lokalne SVG placeholders w primaryContainer z ikona kategorii
- Liczniki na chipach dzielnic: losowe 0-50

## Nawigacja
- Tap karta -> ListingDetailScreen (Hero animation)
- FAB -> CreateListingScreen
- District chip tap -> DistrictPickerBottomSheet
- Profil (header avatar) -> ProfileScreen

## Glowny Gest i Mikrointerakcje
- Pionowy scroll + tap -> detal
- Pull-to-refresh -> odswiez feed
- Staggered reveal: 80ms delay/item na wejsciu
- Haptics: lightImpact (tap karta), heavyImpact (FAB)
- Squish: 0.92 scale na press (karta, FAB, chip)

## Sub-ekrany / Placeholdery
1. ListingDetailScreen - full-screen hero + szczegoly + czat
2. CreateListingScreen - multi-step form
3. DistrictPickerBottomSheet - lista 16 dzielnic z licznikami

## Podpiecie do Preview
W home_variant_registry.dart:
PreviewVariant(label: A: Visual Feed, builder: (_) => const HomeVariantAScreen()),

## Kryteria Akceptacji
- Feed scrolluje plynnie 60fps z 30+ kartami
- Sticky chip bar dziala, filtruje liste (lokalny stan)
- FAB otwiera CreateListingScreen
- Hero animation zdjecie->detal
- Pull-to-refresh pokazuje spinner, odswieza fake data
- Skeleton loading przy pierwszym renderze
- Empty state przy pustej dzielnicy
- Haptics na tap karta i FAB
- Squish na press (karta, FAB, chip)
- Dostepnosc: semantics labels, kontrast WCAG AA

## Hierarchy Contract
1. Najwazniejsze wizualnie: Zdjecie na karcie (hero) - zajmuje most visual weight
2. Glowne CTA: FAB prawy dol - pastelowy, duzy, zawsze widoczny
3. Drugorzedne: District chip bar (sticky, subtelny), tytul/cena na karcie
4. Czego styl nie moze podbic: FAB musi zostac najbardziej widocznym elementem interaktywnym. Chip bar nie moze konkurrowac z karta. Zaden tekst nie moze byc wiekszy niz tytul na karcie.

## Anti-Noise
- Brak statystyk (liczba wyswietlen, polubien)
- Brak promowanych / polecanych bannerow
- Brak opisow w feedzie - tylko tytul + cena
- District filter jako chip bar (nie dropdown, nie modal)
- Brak bottom navigation
- Brak awatarow sprzedajacych na karcie (przeniesione do detal)

## Anti-Klon
Cecha | Wariant A | Inne warianty
Layout | ListView kart hero | Grid (B), Split (C), Stack (D), Bubbles (E)
Gestosc | Niska (1/ekran) | Wysoka (B), Srednia (C,E), Ekstremalnie niska (D)
Glowny gest | Scroll + tap | Scroll + tap (B), Tap district + swipe (C), Swipe L/R/U (D), Tap bubble (E)
CTA | FAB | Header + (B), Kontekstowy FAB (C), Swipe actions (D), Composer bar (E)
District filter | Sticky chip bar | Header dropdown (B), Glowny element (C), Minimal pill (D), Segmented (E)

Gest do zaimplementowania: Pionowy scroll ListView + tap na karte (Hero navigation) + horizontal scroll chip bar.

## Don't Make Me Think
- Pierwszy widok: Duze zdjecie rzeczy + cena + dzielnica - co, ile, gdzie
- Pierwsza akcja: Tap na karte (szczegoly) LUB FAB (dodaj wlasne)
- Celowo ukryte poza Home: Opis przedmiotu, stan szczegolowy, metryczki, mapa odbioru, profil sprzedajacej, historia cen, podobne ogloszenia - wszystko w ListingDetailScreen

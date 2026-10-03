Home Variant D - Swipe Decisions

## Cel wariantu
Tinder-style swipe deck - redukcja paraliżu decyzyjnego. Jedna rzecz na raz. Chce / nie chce / szczegoly. Idealne do szybkiego przegladania w przerwie na kawę.

## Nazwa opisowa
Swipe Decisions

## Dlaczego pasuje do Dzieciecy Lublin
Mamki sa zajete, czasem maja minute. Swipe deck pozwala szybko przejrzec 20 rzeczy w 30 sekund bez scrollowania listy. Micro-commitments.

## Archetyp, gestosc, pierwszy fokus
- Archetyp: Swipe deck (Tinder, Bumble, card swipers)
- Gestosc: Ekstremalnie niska - 1 karta na caly ekran (z peek nastepnej)
- Pierwszy fokus wzroku: Zdjecie na pelny ekran (edge-to-edge, pod status bar) + overlay z tytulem/cena/dzielnica na dole

## Glowne CTA
Swipe actions SA CTA - nie ma osobnego przycisku. Swipe right = Chce to (otwiera czat/zapisuje), Swipe up = Szczegoly. FAB ukryty / opcjonalny Dodaj wlasne w empty state.

## Visual Direction
Pastelowe, karciane - karta z cienkim borderem, cien elevation via surface layering. Peek nastepnej karty (10% wysokosci) z subtelna animacja. Swipe indicators (left/right/up) jako ghost icons podczas dragu.

## ThemeData Notes
- ColorScheme: Lawendowy primary #C8B6E8 (lavender), CardTheme elevation via surface + surfaceContainerLow
- Typography: GoogleFonts.outfit (display) + GoogleFonts.sourceSans3 (body)
- BorderRadius: 24 karta, 16 indicators
- Spacing: Base 16px, karta full-screen minus safe areas
- Elevation: Surface layering 3 poziomy, brak box-shadow

## Paleta kolorow (Light Mode)
Primary: #C8B6E8 (Swipe right indicator, save/action color)
PrimaryContainer: #F3E8FF (Swipe right bg overlay)
Secondary: #A8D5BA (Swipe left indicator - reject)
SecondaryContainer: #E8F5E9 (Swipe left bg overlay)
Surface: #FAFAFA (Tlo ekranu)
SurfaceContainerLow: #FFFFFF (Karta glownej)
SurfaceContainer: #F5F5F5 (Peek nastepnej karty)
OnSurface: #1C1C1C (Tekst glowny na karcie)
OnSurfaceVariant: #616161 (Tekst drugorzedny)
Error: #C62828 (Bledy inline)

## Typografia
Display (App title - minimal): Outfit 20 w700 1.2
Card Title: Outfit 22 w700 1.3
Card Price: Outfit 20 w800 1.2
Card District: SourceSans3 14 w500 1.3
Swipe Indicator Label: Outfit 16 w600 1.2
District Pill (top): Outfit 12 w600 1.2

## Komponenty i Spacing
- SwipeCard: Full-screen hero image, bottom overlay (title, price, district), drag handlers
- SwipeIndicators: Ghost icons left/right/up pokazujace sie podczas dragu (opacity 0->1)
- DistrictPillMinimal: Mały pill w gornym rogu (tap -> reset deck z nowa dzielnica)
- NextCardPeek: 10% wysokosci na dole, subtelny border
- EmptyStateDeck: Ilustracja + Brak wiecej ogloszen w [Dzielnica] + CTA Sprawdz inna dzielnice / Dodaj wlasne
- SkeletonCard: Full-screen shimmer

## Ksztalty, Glebia, Motion
- BorderRadius: 24 (karta), 16 (peek), 12 (indicators)
- Glebia: Karta na wierzchu (surfaceContainerLow), peek nizej (surfaceContainer), tlo (surface)
- Motion: Drag animation (follow finger), snap back (elasticOut 300ms), swipe away (easeOutCubic 250ms), next card entrance (slide up + fade 300ms), indicators fade in/out 150ms

## Treatment Glownego CTA
Swipe actions SĄ CTA:
- Swipe Right (green indicator): Chce to -> otwiera ContactBottomSheet / ChatScreen
- Swipe Left (red indicator): Nie chce -> ukrywa / nastepna karta
- Swipe Up / Tap (blue indicator): Szczegoly -> ListingDetailScreen (Hero)
- Pull Down: Odswiez / reset deck

## Informacje na Home
- Tylko: zdjecie (full), tytul, cena, dzielnica (w overlay na dole)
- Swipe indicators jako podpowiedz gestow (po pierwszym uzyciu mozna ukryc)
- District filter minimalny (pill w rogu)

## Informacje na Sub-ekrany / Bottom Sheety
- ListingDetailScreen (swipe up / tap) - Hero animation
- ContactBottomSheet / ChatScreen (swipe right) - kontakt ze sprzedajaca
- FavoritesStack - osobny stos Zapisane (dostepny z gesture lub FAB w empty state)
- CreateListingScreen (empty state CTA)
- DistrictPickerSheet (tap district pill) - zmiana decku

## Struktura Plikow (sandbox)
lib/features/home/ui/temporary_widgets/variants/
theme/theme_d.dart
home_variant_d.dart
widgets/
swipe_card.dart
swipe_indicators.dart
district_filter_minimal.dart
contact_bottom_sheet.dart
favorites_stack.dart
empty_state_deck.dart
listing_skeleton_deck.dart
data/
fake_listings.dart
lublin_districts.dart

## Układ Ekranu (Wireframe Text)
Status bar: [DistrictPill v]                    (top-right)
                                   
KARTA (full-screen, edge-to-edge):
┌─────────────────────────────┐
│                             │
│        ZDJĘCIE              │  ← Hero image full width
│        (16:9/4:3)           │
│                             │
├─────────────────────────────┤
│ Body z kapturem, roz. 62    │  ← Bottom overlay (gradient bg)
│ 35 zl        🏷️ Srodmiescie │
│ 12 min pieszo  •  2h temu   │
└─────────────────────────────┘
Peek nastepnej: ░░░░░░░░░░░░░░░░ (10% height)

Swipe indicators (pojawiaja sie podczas dragu):
← NIE CHCE          SZCZEGÓLY ↑          CHCĘ TO →

## Fake Data
- 30+ ogloszen, tasowanie przy kazdym nowym decku (shuffle)
- Peek nastepnej karty pokazuje fragment zdjecia
- District pill filtruje deck

## Nawigacja
- Swipe Right -> ContactBottomSheet / ChatScreen
- Swipe Left -> usun z decku, nastepna karta (animacja)
- Swipe Up / Tap -> ListingDetailScreen (Hero animation)
- Pull Down -> odswiez / reshuffle deck
- District pill tap -> DistrictPickerSheet -> nowy deck
- Profil (gesture lub header) -> ProfileScreen

## Glowny Gest i Mikrointerakcje
- Swipe Left/Right/Up - glowne gesty decyzyjne
- Drag follows finger (real-time), snap back elasticOut
- Swipe threshold: 80px width / 100px height
- Haptics: lightImpact (drag start), mediumImpact (threshold reached), heavyImpact (swipe action executed)
- Squish: 0.95 scale na drag start
- Indicators fade in/out z drag distance
- Peek next card parallax effect

## Sub-ekrany / Placeholdery
1. ListingDetailScreen (swipe up)
2. ContactBottomSheet / ChatScreen (swipe right)
3. FavoritesStack (osobny widok zapisanych)
4. CreateListingScreen (empty state)
5. DistrictPickerSheet (district pill tap)

## Podpiecie do Preview
PreviewVariant(label: D: Swipe Decisions, builder: (_) => const HomeVariantDScreen()),

## Kryteria Akceptacji
- Karta zajmuje caly ekran (minus safe areas)
- Drag follows finger plynnie 60fps
- Swipe thresholds dzialaja: left/right/up
- Snap back elasticOut przy nieosiagnieciu progu
- Nastepna karta animuje sie slide up + fade
- Peek nastepnej karty widoczny (10%)
- Indicators pokazuja sie podczas dragu
- District pill filtruje deck
- Empty state przy skonczonych kartach
- Haptics na kazdym etapie drag/swipe
- Hero animation swipe up -> detal

## Hierarchy Contract
1. Najwazniejsze: Karta (tresc + akcje) - 90% ekranu, full focus
2. Glowne CTA: Swipe actions (Left/Right/Up) - to JEST interfejs, nie ma przyciskow
3. Drugorzedne: District pill (minimalny, rog), swipe indicators (ghost, contextual)
4. Czego styl nie moze podbic: Karta musi byc czysta, bez chrome. Indicators nie moga zaslonic zdjecia. Zero header, zero FAB, zero bottom nav.

## Anti-Noise
- Zero chrome. Tylko karta.
- District filter minimalny (pill w rogu).
- Brak listy, brak gridu, brak scrollowania listy.
- Brak header actions.
- Brak bottom nav.
- To NIE jest feed - to decision engine.

## Anti-Klon
Cecha | Wariant D | Inne warianty
Layout | Full-screen card stack | ListView (A), Grid (B), Split (C), Bubbles (E)
Gestosc | Ekstremalnie niska (1/ekran) | Niska (A), Wysoka (B), Srednia (C,E)
Glowny gest | Swipe L/R/U | Scroll + tap (A,B), Tap district + swipe (C), Tap bubble (E)
CTA | Swipe actions | FAB (A), Header + (B), Kontekstowy FAB (C), Composer bar (E)
District filter | Minimalny pill | Chip bar (A), Dropdown (B), Glowny element (C), Segmented (E)

Gest do zaimplementowania: Drag gesture (PanGestureRecognizer) na karcie -> swipe left/right/up z thresholdami + snap back + next card animation.

## Don't Make Me Think
- Pierwszy widok: Pelnoekranowe zdjecie rzeczy - co to jest?
- Pierwsza akcja: Swipe w prawo (chce), lewo (nie chce), gora (szczegoly) - intuicyjne, bez nauki
- Celowo ukryte poza Home: Wszystko inne. Opis, stan, metryczki, mapa, czat, profil sprzedajacej, historia, podobne - wszystko w ListingDetailScreen / ContactBottomSheet. Globalny feed nie istnieje - tylko stos do decyzji.

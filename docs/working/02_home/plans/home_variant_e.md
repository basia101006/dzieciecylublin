Home Variant E - Community Feed

## Cel wariantu
Social feed / messaging style - ogloszenie to watek rozmowy. Community feel. Polaczenie grup FB w jednym miejscu (IDEA).

## Nazwa opisowa
Community Feed

## Dlaczego pasuje do Dzieciecy Lublin
IDEA: polaczyc miliony grup na Facebooku, mozliwosc rozmow z innymi Mamami. Ogloszenie = watek rozmowy. Social first.

## Archetyp, gestosc, pierwszy fokus
- Archetyp: Social feed / messaging (WhatsApp, Messenger, Discord, Facebook Groups)
- Gestosc: Srednia - watkow na ekranie 3-5, kazdy = bubble z zdjeciem + kontekst
- Pierwszy fokus wzroku: Avatar sprzedajacej + imie + dzielnica + 2h temu - social context first, zdjecie przedmiotu jako attachment w bubblu

## Glowne CTA
Composer bar na dole (jak w czacie): TextField Co dzis oddajesz? + ikona kamery + ikona mapy (dzielnica). Zawsze widoczny, focusNode auto-show klawiature. HeavyImpact na send.

## Visual Direction
Pastelowe, konwersacyjne - bubble style (incoming/outgoing colors), avatars z pastelowymi tlami, borderRadius 20 bubble, 8px tail dla incoming. Typografia luzniejsza, lineHeight 1.5.

## ThemeData Notes
- ColorScheme: Koralowy primary #F8B4A4 (coral), ChatBubbleTheme custom (incoming: surfaceContainerHighest, outgoing: primaryContainer)
- Typography: GoogleFonts.comfortaa (display) + GoogleFonts.nunitoSans (body)
- BorderRadius: 20 (bubble), 12 (avatar), 24 (composer bar)
- Spacing: Base 12px, bubble gap 12, composer bar padding 16
- Elevation: Bubble elevation via surface color shifts, composer bar elevation via surfaceContainerHighest

## Paleta kolorow (Light Mode)
Primary: #F8B4A4 (Composer bar, outgoing bubble, CTA)
PrimaryContainer: #FFF0ED (Outgoing bubble bg, composer bg)
Secondary: #A8D5BA (Incoming bubble accent, system messages)
Surface: #FAFAFA (Tlo ekranu)
SurfaceContainerHighest: #FFFFFF (Incoming bubble, composer bar)
SurfaceContainer: #F5F5F5 (System message bubbles)
OnSurface: #1C1C1C (Tekst glowny)
OnSurfaceVariant: #616161 (Tekst drugorzedny - czas, dzielnica)
Error: #C62828 (Bledy inline)

## Typografia
Display (App title): Comfortaa 24 w700 1.2
Bubble Sender Name: NunitoSans 14 w600 1.3
Bubble Title: NunitoSans 16 w600 1.4
Bubble Price: NunitoSans 16 w700 1.3
Bubble Meta (district/time): NunitoSans 12 w400 1.5
Composer Hint: NunitoSans 15 w400 1.5

## Komponenty i Spacing
- ListingBubble: Avatar (36dp) + sender name + district + time, content: image attachment + title + price, tail (incoming)
- ComposerBar: Fixed bottom, TextField (hint: Co dzis oddajesz?), camera icon, district icon, send button
- DistrictSegmentedControl: Header segmented (3-5 visible, rest overflow menu)
- SystemBubble: Stylizowany inaczej (admin, eventy, promocje)
- SkeletonBubble: Shimmer placeholder matching bubble structure
- EmptyState: Ilustracja + Jeszcze nie ma wiadomosci w tej dzielnicy + CTA Napisz pierwsza wiadomosc

## Ksztalty, Glebia, Motion
- BorderRadius: 20 (bubble), 18 (avatar), 24 (composer bar)
- Glebia: Incoming bubble (surfaceContainerHighest), Outgoing (primaryContainer), Composer (surfaceContainerHighest + shadow)
- Motion: Staggered bubble reveal 80ms/item, composer bar slide up on focus, keyboard avoidance, image attachment expand tap, pull-to-refresh

## Treatment Glownego CTA
Composer bar: Staly CTA na dole. TextField z auto-focus opcja, kamera (zdjecie), mapa (dzielnica), send (primary fill). HeavyImpact na send. Zawsze widoczny, nigdy nie schowuje sie.

## Informacje na Home
- Watki (bubbles): avatar + imie + dzielnica + czas + zdjecie przedmiotu (attachment) + tytul + cena
- District filter: segmented control w headerze
- Composer bar: staly input na dole
- Tylko konwersacje - nie klasyczne ogloszenia

## Informacje na Sub-ekrany / Bottom Sheety
- ThreadDetailScreen - watek z pelnym czatem, zdjeciami, mapa odbioru
- CreateListingComposer - rozwijany z composer baru (multi-step w bottom sheet)
- DistrictPickerSheet (z header segmented control)
- ProfileScreen (tap avatar w headerze/bubblu)

## Struktura Plikow (sandbox)
lib/features/home/ui/temporary_widgets/variants/
theme/theme_e.dart
home_variant_e.dart
widgets/
listing_bubble_chat.dart
composer_bar.dart
district_filter_segmented.dart
system_bubble.dart
thread_detail_screen.dart
create_listing_composer.dart
empty_state_chat.dart
listing_skeleton_bubble.dart
data/
fake_listings.dart
lublin_districts.dart
fake_conversations.dart  # dane do bubble feed

## Układ Ekranu (Wireframe Text)
Header: [Dzielnica v] Dzieciecy Lublin [Avatar]
         Segmented: [Srodmiescie] [Wieniawa] [Czechow] [Wiecej...]

ListView (bubbles, incoming style):
┌─────────────────────────────────┐
│ 👤 Anna K.    Srodmiescie 2h    │  ← Avatar + name + district + time
│ ┌─────────────────────────────┐ │
│ │     ZDJĘCIE (attachment)    │ │  ← Image attachment w bubblu
│ ├─────────────────────────────┤ │
│ │ Body z kapturem, roz. 62    │ │
│ │ 35 zl                       │ │
│ └─────────────────────────────┘ │
└─────────────────────────────────┘
┌─────────────────────────────────┐
│ 👤 Kasia M.   Wieniawa 5h       │
│ ┌─────────────────────────────┐ │
│ │     ZDJĘCIE                 │ │
│ ├─────────────────────────────┤ │
│ │ Wozek 3w1 Lionelo           │ │
│ │ ZA DARMO                    │ │
│ └─────────────────────────────┘ │
└─────────────────────────────────┘
...

ComposerBar (fixed bottom):
[ Co dzis oddajesz? ] [📷] [📍] [Wyślij ▶]

## Fake Data
- 20+ watkow (konwersacje) z realistycznymi: imionami, dzielnicami, czasami, zdjeciami, tytulami, cenami
- System messages: Nowe ogloszenie w okolicy, Przypomnienie, Promocja tydzień
- Avatars: SVG placeholders z pastelowymi tlami (primaryContainer variants)

## Nawigacja
- Tap bubble -> ThreadDetailScreen (pelny czat + zdjecia + mapa)
- Composer bar tap -> CreateListingComposer (bottom sheet multi-step)
- District segmented tap -> DistrictPickerSheet
- Tap avatar -> ProfileScreen (lub profil sprzedajacej)
- Profil (header avatar) -> ProfileScreen

## Glowny Gest i Mikrointerakcje
- Tap bubble -> otwiera watek (slide up transition)
- Long press bubble -> quick actions (ulubione, zgloś, udostepnij)
- Pull-to-refresh -> odswiez feed
- Composer bar focus -> klawiatura + slide up composer
- Haptics: lightImpact (tap bubble), mediumImpact (long press), heavyImpact (send)
- Squish: 0.96 scale na tap bubble, 0.98 na composer send
- Staggered reveal: 80ms delay/bubble

## Sub-ekrany / Placeholdery
1. ThreadDetailScreen - pelny czat, galeria zdjec, mapa odbioru, przycisk Umow sie na odbior
2. CreateListingComposer - bottom sheet: zdjecia -> kategoria -> dzielnica -> opis -> cena -> publikuj
3. DistrictPickerSheet - z mapa opcjonalna

## Podpiecie do Preview
PreviewVariant(label: E: Community Feed, builder: (_) => const HomeVariantEScreen()),

## Kryteria Akceptacji
- Bubbles renderuja sie poprawnie (incoming/outgoing/system)
- Avatar + name + district + time widoczne
- Image attachment w bubblu (tap -> expand/fullscreen)
- Composer bar zawsze widoczny na dole, keyboard avoidance dziala
- District segmented control filtruje feed
- Tap bubble -> ThreadDetailScreen (slide up)
- Long press -> quick actions menu
- Pull-to-refresh dziala
- Skeleton loading
- Empty state
- Haptics na tap, long press, send
- Keyboard avoidance przy composer

## Hierarchy Contract
1. Najwazniejsze: Watki (bubbles z awatarami) - social context first
2. Glowne CTA: Composer bar (staly na dole) - zawsze widoczny, primary action
3. Drugorzedne: District segmented control (header), system messages
4. Czego styl nie moze podbic: Composer bar musi byc zawsze widoczny i najbardziej widocznym elementem interaktywnym na dole. Bubbles nie moga byc zasloniete. Avatary musza byc czytelne.

## Anti-Noise
- Brak klasycznych kart ogloszen - sa watkami
- Brak gridow, brak kart hero
- Brak FAB
- Brak mapy
- Brak swipe deck
- Tylko konwersacje. Systemowe watki (admin, eventy) odroznione stylem.

## Anti-Klon
Cecha | Wariant E | Inne warianty
Layout | Chat bubbles list | ListView (A), Grid (B), Split (C), Stack (D)
Gestosc | Srednia | Niska (A), Wysoka (B), Srednia (C), Ekstremalnie niska (D)
Glowny gest | Tap + long press | Scroll + tap (A,B), Tap district + swipe (C), Swipe L/R/U (D)
CTA | Composer bar | FAB (A), Header + (B), Kontekstowy FAB (C), Swipe actions (E)
District filter | Header segmented | Chip bar (A), Dropdown (B), Glowny element (C), Minimal pill (D)

Gest do zaimplementowania: Tap bubble -> slide up ThreadDetailScreen + long press -> quick actions + composer bar TextField focus -> keyboard + slide up.

## Don't Make Me Think
- Pierwszy widok: Rozmowy z Mamami z okolicy - avatary, imiona, dzielnice
- Pierwsza akcja: Tap na watek (czytasz/odpisujesz) LUB piszesz w composer bar (dodajesz swoje)
- Celowo ukryte poza Home: Pelny czat, galeria zdjec, mapa odbioru, profil sprzedajacej, historia rozmowy - wszystko w ThreadDetailScreen. Klasyczne pole ogloszenia (opis, stan, metryczki) rozlane w watku.

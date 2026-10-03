# Home Variant B – Feed "Od Mam Dla Mam"

## Cel wariantu
Pokazać ogłoszenia jako feed społecznościowy – lista kart z podziałem na dzielnice (chipy), budująca zaufanie i nawiązki między mamami. "Co nowego u sąsiadek?"

## Opisowa nazwa
Feed "Od Mam Dla Mam"

## Dlaczego pasuje do tej apki
Dziecięcy Lublin to nie tylko marketplace – to społeczność mam. Feed pozwala "być na bieżąco", zobaczyć co nowego, od kogo, z możliwością szybkiego kontaktu. Buduje powracalność przez curiosity gap.

## Archetyp, gęstość, pierwszy fokus
- Archetyp: Social Feed
- Gęstość: Średnia (chipy dzielnic + lista kart)
- Pierwszy fokus wzroku: Wybrany chip dzielnicy + pierwsza karta ogłoszenia (zdjęcie + tytuł + cena)

## Główne CTA
Przycisk "+" w dolnym środku (BottomAppBar) – outline → fill po tapie, medium impact haptics, tooltip "Dodaj ogłoszenie"

## Visual Direction
- Ciepła, miękka paleta: beże (#FDF8F3), piaskowe (#F5F0EB), pastelowe zielone (#A8D5BA), koralowe akcenty (#FF6B35)
- Zaokrąglone karty (16px), subtelne cienie (elevation 1-2)
- Avatary sprzedających (inicjały w kole), badge "Mama z [Dzielnica]"
- Brak ostrych krawędzi, płynne przejścia
- `google_fonts`: `DM Sans` (display, w600-700) + `Nunito` (body, w400-500)

## ThemeData Notes
- `ColorScheme.fromSeed(seedColor: Color(0xFFFF6B35), brightness: Brightness.light)`
- `Primary`: #FF6B35 (koralowy)
- `PrimaryContainer`: #FFF0EB
- `Secondary`: #A8D5BA (miękka zieleń)
- `SecondaryContainer`: #E8F5EE
- `Surface`: #FDF8F3 (ciepłe białe)
- `SurfaceVariant`: #F5F0EB
- `SurfaceContainerHighest`: #EDE5DD
- `OnSurface`: #2D2A26
- `OnSurfaceVariant`: #6B655F
- `Outline`: #D4CFC5
- `Shadow`: #C9B8A8 (ciepły cień)
- Fonty: `DM Sans` (headings, w700) + `Nunito` (body, w400)
- `CardTheme`: elevation 1, shadowColor: #C9B8A8, shape: RoundedRectangleBorder(16), color: Surface
- `ChipTheme`: backgroundColor: SurfaceVariant, selectedColor: PrimaryContainer, labelStyle: Nunito w600
- `BottomAppBarTheme`: height: 72, elevation: 8, surfaceTintColor: Surface

## Paleta kolorów
| Rola | Light |
|------|-------|
| Primary / CTA | #FF6B35 |
| Primary Container | #FFF0EB |
| On Primary | #FFFFFF |
| Secondary / Akcent | #A8D5BA |
| Secondary Container | #E8F5EE |
| Surface | #FDF8F3 |
| Surface Variant | #F5F0EB |
| Surface Container | #EDE5DD |
| On Surface | #2D2A26 |
| On Surface Variant | #6B655F |
| Outline | #D4CFC5 |
| Shadow | #C9B8A8 |
| Chip Selected | #FFF0EB |
| Chip Unselected | #F5F0EB |
| Avatar BG (fallback) | #FF6B35 / #A8D5BA / #FF9F1C (cykl) |

## Typografia
- Display Small (nagłówek sekcji): DM Sans 20/28, w700
- Headline Small (tytuł ogłoszenia): DM Sans 18/24, w600
- Title Medium (cena, kategoria): Nunito 14/20, w600
- Body Medium (opis, odległość): Nunito 14/20, w400
- Label Large (chip dzielnicy): Nunito 13/18, w600
- Label Small (czas, badge): Nunito 11/14, w500

## Komponenty i spacing
- Grid: 4px base unit
- Padding ekranu: 16px (wszystkie boki)
- Gap między kartami: 12px
- Chipy dzielnic: height 36px, padding horizontal 16px, gap 8px
- Karta ogłoszenia: zdjęcie 100% szerokości × 160px (16:10), padding treści 16px
- Avatar: 36×36, border 2px Surface
- BottomAppBar: 72px wysokość, FAB w centrum (notch)

## Kształty, głębia, motion
- Kształty: karty 16px radius, chipy 18px (fully rounded), avatary okrągłe, FAB okrągły w notch
- Głębia: Surface (0) → Karty (1) → BottomAppBar/FAB (2) → Modal sheets (3)
- Motion:
  - Scroll feed: standardowy, bez parallax
  - Tap chip dzielnicy: crossfade listy 200ms, Curves.easeOutCubic
  - Pojawianie się kart: staggered 60ms/item, fade + slide up 20px
  - Tap karta → Detail: Hero animation zdjęcia + slide up
  - FAB w BottomAppBar: scale 0.95, medium impact
  - Pull-to-refresh: custom indicator (koralowy), light impact

## Treatment głównego CTA
BottomAppBar z FAB w notch:
- FAB: Primary fill, OnPrimary icon, 56×56, notch margin 8px
- Stan domyślny: elevation 4
- Pressed: scale 0.95, elevation 2, medium impact
- Tooltip: "Dodaj ogłoszenie"
- Gdy scroll w dół → BottomAppBar chowa się (hide on scroll), scroll w górę → pokazuje

## Informacje na Home
1. **Chipy dzielnic** (poziomy scroll, multi-select opcjonalnie): "Wszystkie", "Śródmieście", "Sławinek", "Wrotków", "Czuby", "Abramowice"…
2. **Feed ogłoszeń** (pionowy scroll):
   - Karta: zdjęcie (16:10), avatar sprzedającej + imię + dzielnica + czas, tytuł, cena (lub "ZA DARMO" w Secondary), kategoria, odległość
   - Separator: subtelna linia Outline
3. **Empty state** (gdy brak ogłoszeń w dzielnicy): ilustracja + "Tu nic nie ma. Bądź pierwszą!" + CTA
4. **BottomAppBar** z FAB "+" w centrum

## Informacje na sub-ekrany / bottom sheety
- **Detail Screen** (Hero transition zdjęcia): pełne zdjęcia (galeria), opis, cena, kategoria, dzielnica, avatar + imię sprzedającej, przycisk "Kontakt" (chat/telefon), mapa z punktem odbioru
- **Add Listing Flow** (po FAB): modal bottom sheet wieloetapowy (zdjęcia → kategoria → tytuł/opis → cena → dzielnica → publikuj)
- **Filter Bottom Sheet** (opcjonalnie, z ikony filtru w AppBar): kategorie, zakres cen, stan, tylko za darmo
- **Profile Screen** – istniejący

## Struktura plików
```
lib/features/home/ui/temporary_widgets/variants/
  home_variant_b.dart              # Główny ekran feed
  home_variant_b/
    feed_list.dart                 # ListView z staggered animations
    district_chips.dart            # Poziome chipy dzielnic
    listing_card.dart              # Karta ogłoszenia
    listing_avatar.dart            # Avatar sprzedającej
    empty_state.dart               # Empty state widget
    bottom_app_bar.dart            # BottomAppBar z FAB
    detail_screen.dart             # Detail Screen (placeholder)
    add_listing_flow.dart          # Add Listing Flow (placeholder)
    fake_data.dart                 # Fake listings + sellers
    theme.dart                     # ThemeData dla wariantu B
```

## Układ ekranu (wireframe tekstowy)
```
┌─────────────────────────────────────┐
│  Status Bar                         │
├─────────────────────────────────────┤
│  🔍  Wszystkie  Śródmieście  Sław.. │  ← Chipy dzielnic (horizontal scroll)
├─────────────────────────────────────┤
│                                     │
│  ┌─────────────────────────────┐    │
│  │  📷  [ZDJĘCIE OGŁOSZENIA]   │    │  ← Karta 1
│  ├─────────────────────────────┤    │
│  │  👤 Anna K.  Sławinek  15m  │    │
│  │  Wózek 3w1 Cybex Priam      │    │
│  │  💰 450 zł      🏷️ Wózki     │    │
│  │  📍 1.2 km                  │    │
│  └─────────────────────────────┘    │
│                                     │
│  ┌─────────────────────────────┐    │
│  │  📷  [ZDJĘCIE]              │    │  ← Karta 2
│  ├─────────────────────────────┤    │
│  │  👤 Marta W.  Centrum  2h   │    │
│  │  Ubranka 86/92 mix          │    │
│  │  🟢 ZA DARMO    🏷️ Ubrania   │    │
│  │  📍 0.8 km                  │    │
│  └─────────────────────────────┘    │
│                                     │
│  ┌─────────────────────────────┐    │
│  │  📷  [ZDJĘCIE]              │    │  ← Karta 3
│  ├─────────────────────────────┤    │
│  │  👤 Kasia M.  Wrotków  1d   │    │
│  │  Krzesło do karmienia       │    │
│  │  💰 120 zł    🏷️ Sprzęt      │    │
│  │  📍 2.1 km                  │    │
│  └─────────────────────────────┘    │
│           ...                       │
├─────────────────────────────────────┤
│        ┌─────────┐                  │  ← BottomAppBar
│        │    +    │  FAB w notch     │
│        └─────────┘                  │
└─────────────────────────────────────┘
```

## Fake Data
```dart
final fakeSellers = [
  Seller(id: 's1', name: 'Anna K.', district: 'Sławinek', avatarColor: 0xFFFF6B35),
  Seller(id: 's2', name: 'Marta W.', district: 'Centrum', avatarColor: 0xFFA8D5BA),
  Seller(id: 's3', name: 'Kasia M.', district: 'Wrotków', avatarColor: 0xFFFF9F1C),
  Seller(id: 's4', name: 'Ewa P.', district: 'Czuby', avatarColor: 0xFFFF6B35),
  Seller(id: 's5', name: 'Monika L.', district: 'Abramowice', avatarColor: 0xFFA8D5BA),
];

final fakeListings = [
  Listing(id: '1', title: 'Wózek 3w1 Cybex Priam', price: 450, isFree: false, district: 'slawinek', category: 'Wózki', imageUrl: 'assets/fake/stroller1.jpg', sellerId: 's1', timeAgo: '15 min temu', distance: '1.2 km'),
  Listing(id: '2', title: 'Ubranka 86/92 mix', price: 0, isFree: true, district: 'srodmiescie', category: 'Ubrania', imageUrl: 'assets/fake/clothes1.jpg', sellerId: 's2', timeAgo: '2 godz.', distance: '0.8 km'),
  Listing(id: '3', title: 'Krzesło do karmienia IKEA', price: 120, isFree: false, district: 'wrotkow', category: 'Sprzęt', imageUrl: 'assets/fake/chair1.jpg', sellerId: 's3', timeAgo: '1 dzień', distance: '2.1 km'),
  Listing(id: '4', title: 'Manetka edukacyjna', price: 35, isFree: false, district: 'czuby', category: 'Zabawki', imageUrl: 'assets/fake/mat1.jpg', sellerId: 's4', timeAgo: '3 godz.', distance: '1.5 km'),
  Listing(id: '5', title: 'Kocyk bambusowy 2x', price: 0, isFree: true, district: 'abramowice', category: 'Tekstylia', imageUrl: 'assets/fake/blanket1.jpg', sellerId: 's5', timeAgo: '5 godz.', distance: '3.2 km'),
  Listing(id: '6', title: 'Buty pierwsze 19/20', price: 45, isFree: false, district: 'slawinek', category: 'Buty', imageUrl: 'assets/fake/shoes1.jpg', sellerId: 's1', timeAgo: '1 dzień', distance: '1.1 km'),
  Listing(id: '7', title: 'Autoseat Maxi-Cosi', price: 380, isFree: false, district: 'srodmiescie', category: 'Fotelik', imageUrl: 'assets/fake/seat1.jpg', sellerId: 's2', timeAgo: '4 godz.', distance: '0.5 km'),
  Listing(id: '8', title: 'Zestaw do kąpieli', price: 0, isFree: true, district: 'wrotkow', category: 'Kąpiel', imageUrl: 'assets/fake/bath1.jpg', sellerId: 's3', timeAgo: '2 dni', distance: '2.3 km'),
];

final districtChips = ['Wszystkie', 'Śródmieście', 'Sławinek', 'Wrotków', 'Czuby', 'Abramowice'];
```

## Nawigacja
- Home (Feed) → Tap karta → Detail Screen (Hero push)
- Home → Tap chip dzielnicy → filtruje feed (crossfade)
- Home → FAB → Add Listing Flow (modal bottom sheet)
- Detail Screen → "Kontakt" → Chat/Telefon (placeholder)
- Profile Screen: dostępny przez switcher

## Główny gest i mikrointerakcje
1. **Pionowy scroll feedu** – płynny, standardowy fizyki
2. **Poziomy scroll chipów dzielnic** – snap do środka, haptic light na zmianę
3. **Tap na chip dzielnicy** → crossfade listy 200ms, medium impact
4. **Tap na kartę** → Hero animation zdjęcia + slide up Detail Screen (300ms)
5. **Pull-to-refresh** → custom indicator (koralowy), odświeżenie, light impact
6. **Scroll w dół** → BottomAppBar chowa się (hide), scroll w górę → pokazuje
7. **FAB tap** → scale 0.95, medium impact, otwarcie Add Listing Flow
8. **Swipe right na karcie** (opcjonalnie) → "Zapisz" / "Udostępnij" actions

## Sub-ekrany / placeholdery
1. **Detail Screen** – placeholder z Hero tag zdjęcia, AppBar "Szczegóły"
2. **Add Listing Flow** – placeholder wieloetapowy bottom sheet
3. **Filter Bottom Sheet** – placeholder z sekcjami: kategorie, cena, stan
4. **Profile Screen** – istniejący

## Sposób podpięcia do preview
W `home_variant_registry.dart`:
```dart
import 'variants/home_variant_b.dart';
PreviewVariant(label: 'B', builder: (_) => const HomeVariantBScreen()),
```
W `variant_manifest.md` status B: `pending` → `building` → `ready`

## Kryteria akceptacji
- [ ] Feed ładuje się < 2s, pokazuje min 8 ogłoszeń
- [ ] Chipy dzielnic filtrują feed z crossfade 200ms
- [ ] Karty: zdjęcie, avatar, imię, dzielnica, czas, tytuł, cena, kategoria, odległość
- [ ] "ZA DARMO" wyświetlane w Secondary (#A8D5BA), ceny w OnSurface
- [ ] Staggered reveal kart: 60ms delay, fade + slide up
- [ ] Hero transition zdjęcia do Detail Screen
- [ ] BottomAppBar chowa się/pokazuje na scroll
- [ ] FAB otwiera Add Listing Flow
- [ ] Pull-to-refresh działa
- [ ] Fake data: min 6 dzielnic, min 8 ogłoszeń, 5 sprzedających
- [ ] ThemeData spójne: ciepła paleta, zaokrąglenia, cienie, typografia
- [ ] Haptics: chip medium, karta medium, FAB medium, refresh light
- [ ] Brak błędów `flutter analyze`
- [ ] Działa na iOS i Android

---

## Hierarchy Contract
**Co jest wizualnie najważniejsze:** Pierwsza karta ogłoszenia w feedzie (zdjęcie + tytuł + cena) pod wybranym chipem dzielnicy.
**Jak wygląda główne CTA:** FAB w notch BottomAppBar, Primary fill, ikona +, 56×56, medium impact. Chowa się na scroll w dół.
**Co jest drugorzędne:** Chipy dzielnic (narzędzie filtrowania), avatar sprzedającej, czas, odległość, kategoria.
**Czego styl nie może podbić do tej samej wagi:** Żadna karta nie może wyglądać jak CTA (pełne wypełnienie Primary). Tylko FAB ma pełne wypełnienie. Chipy nigdy nie są Primary fill. Karty zawsze Surface z elevation 1.

---

## Anti-Noise
- **Nie dodaj:** Mapy, statystyk, dashboardu, wyszukiwarki na wierzchu (przeniesiona do Filter Sheet), bannerów, paginacji (infinite scroll), "moich ogłoszeń" jako sekcji na Home.
- **Ograniczenie tekstu:** Tytuł max 2 linie, opis max 1 linia (truncate), cena + kategoria w jednej linii. Zero długich opisów.
- **Styl wspiera fokus:** Ciepła paleta buduje zaufanie. Zdjęcie w karcie to największy element wizualny. Cena "ZA DARMO" w zieleni – natychmiast widoczna.
- **Różnica od pozostałych:** A to mapa (przestrzeń), C to kafelki (zadania). B to *feed społecznościowy* – scroll, czas, ludzie.

---

## Anty-Klon
- **W czym różni się od A (Mapa):** A to pan/zoom przestrzenne; B to scroll czasowy. A pokazuje "gdzie"; B pokazuje "kto/co nowego". A ma bottom sheet; B ma ciągły feed.
- **W czym różni się od C (Akcje):** C to 3 kafelki – dashboard zadań; B to ciągła lista – feed treści. C nie ma scrollowania na Home; B to scroll.
- **Czego celowo nie robi:** Nie pokazuje mapy. Nie ma siatki kategorii. Nie separuje "moje ogłoszenia" na Home. Nie ma FAB nad treścią (tylko w BottomAppBar).
- **Gest do zaimplementowania:** Pionowy scroll feedu + poziomy scroll chipów + tap karta → Hero push. Chipy muszą filtrować z crossfade. FAB w BottomAppBar z hide-on-scroll.

---

## Don't Make Me Think
- **Co user widzi jako pierwsze:** Feed z nowymi ogłoszeniami w swojej dzielnicy (domyślnie "Wszystkie" lub ostatnia wybrana).
- **Co user robi jako pierwsze:** Scrolluje w dół, żeby zobaczyć co nowego. Albo tapa chip dzielnicy.
- **Co celowo ukrywam poza Home:** Wyszukiwarkę, filtry zaawansowane, moje ogłoszenia, ustawienia, profil, statystyki, mapę – wszystko w Detail/Filter/Profile.
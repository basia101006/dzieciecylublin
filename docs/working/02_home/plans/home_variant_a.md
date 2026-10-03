# Home Variant A – Mapa Dzielnic

## Cel wariantu
Pokazać ogłoszenia w kontekście przestrzennym – mapa Lublina z granicami dzielnic jako główny interfejs. Użytkownikka wybiera dzielnicę tapem, widzi klastetry ogłoszeń, otwiera dolny arkusz z listą.

## Opisowa nazwa
Mapa Dzielnic

## Dlaczego pasuje do tej apki
Dziecięcy Lublin to marketplace oparte na odbiórze osobistym w dzielnicy. Mammy myślą przestrzennie: "co jest w mojej okolicy", "czy ktoś w Sławinku sprzedaje wózek". Mapa odzwierciedla ten model mentalny bezpośrednio.

## Archetyp, gęstość, pierwszy fokus
- Archetyp: Spatial Explorer
- Gęstość: Niska (mapa) → wysoka na żądanie (dolny arkusz)
- Pierwszy fokus wzroku: Mapa Lublina z podświetloną aktualną dzielnicą

## Główne CTA
FAB (prawy dolny róg): "Dodaj ogłoszenie" – pełne wypełnienie, ikona +, 56×56, heavy impact haptics

## Visual Direction
- Ciemna mapa bazowa (MapLibre/Flutter Map, styl "dark muted")
- Klastetry ogłoszeń jako kolorowe kółka z liczbą (ciepły pomarańcz/koralowy #FF6B35)
- Wybrana dzielnica: kontur #FF6B35, wypełnienie 12% opacity
- Dolny arkusz: biała powierzchnia, zaokrąglone górne rogi 24px, drag handle
- Minimalny chrome: brak AppBar, status bar transparentny

## ThemeData Notes
- `ColorScheme.fromSeed(seedColor: Color(0xFFFF6B35), brightness: Brightness.light)`
- `Primary`: #FF6B35 (koralowy)
- `Surface`: #FFFFFF
- `SurfaceContainerHighest`: #F5F5F5 (dla bottom sheet)
- `OnSurface`: #1A1A1A
- `Outline`: #E0E0E0
- Fonty: `Plus Jakarta Sans` (display, weight 700-800) + `Inter` (body, weight 400-500)
- `CardTheme`: elevation 0, shape: RoundedRectangleBorder(borderRadius: 16), color: SurfaceContainerHighest
- `BottomSheetTheme`: modalBarrierColor: Colors.black54, shape: RoundedRectangleBorder(topLeft: 24, topRight: 24)

## Paleta kolorów
| Rola | Light |
|------|-------|
| Primary / CTA | #FF6B35 |
| Primary Container | #FFF0EB |
| On Primary | #FFFFFF |
| Surface | #FFFFFF |
| Surface Variant | #F5F5F5 |
| On Surface | #1A1A1A |
| On Surface Variant | #666666 |
| Outline | #E0E0E0 |
| Cluster (1-3) | #FF6B35 |
| Cluster (4-9) | #FF9F1C |
| Cluster (10+) | #FF3D00 |
| District Selected Border | #FF6B35 |
| District Selected Fill | #FF6B351E (12%) |

## Typografia
- Display Large (mapa – nazwa dzielnicy): Plus Jakarta Sans 32/40, w700
- Headline Medium (bottom sheet title): Plus Jakarta Sans 24/32, w700
- Title Large (ogłoszenie w arkuszu): Inter 18/24, w600
- Body Medium (opis, cena): Inter 14/20, w400
- Label Large (chip kategoria): Inter 12/16, w600

## Komponenty i spacing
- Grid: 4px base unit
- Padding ekranu: 16px (lewo/prawo), 0 (góra/dół – mapa edge-to-edge)
- Bottom sheet padding: 24px
- Gap w liście: 12px
- Klastetry: rozmiar zależny od zoomu (min 32px, max 64px)
- FAB: 56×56, margin 16px od krawędzi safe area

## Kształty, głębia, motion
- Kształty: mapa organiczna, arkusze zaokrąglone 24px, FAB okrągły
- Głębia: mapa (z-index 0) → cluster (1) → bottom sheet (2) → FAB (3)
- Motion:
  - Pan/zoom mapy: natychmiastowe, bez opóźnienia
  - Tap na dzielnicę → bottom sheet: slide up 300ms, Curves.easeOutCubic
  - Zamknięcie arkusza: swipe down lub tap na tło → slide down 250ms, Curves.easeInCubic
  - Pojawianie się klastrów: fade-in 200ms + scale 0.9→1.0
  - FAB press: scale 0.95, heavy impact haptics

## Treatment głównego CTA
FAB z ikoną `Icons.add`:
- Stan domyślny: Primary fill, OnPrimary text/icon, elevation 4
- Pressed: scale 0.95, elevation 2, heavy impact
- Focus: outline 2px PrimaryContainer
- Tooltip: "Dodaj ogłoszenie"

## Informacje na Home
1. Mapa Lublina z granicami dzielnic
2. Klastetry ogłoszeń (liczba w okręgu)
3. Wybrana dzielnica (kontur + nazwa w toolipie / nagłówku arkusza)
4. Dolny arkusz z listą ogłoszeń wybranej dzielnicy (zdjęcie, tytuł, cena, odległość, kategoria)
5. FAB "Dodaj ogłoszenie"

## Informacje na sub-ekrany / bottom sheety
- **Bottom Sheet Lista Ogłoszeń** (po tapie dzielnicy / klastra):
  - Nagłówek: nazwa dzielnicy + liczba ogłoszeń + drag handle
  - Lista: karta ogłoszenia (zdjęcie 80×80, tytuł, cena/za darmo, kategoria, odległość w km/m)
  - Tap na kartę → Detail Screen (placeholder)
  - Pull-to-refresh
  - Empty state: "Tu nic nie ma. Bądź pierwszą!" + FAB w arkuszu
- **Detail Screen** (placeholder): pełne zdjęcia, opis, kontakt, mapa z punktem odbioru
- **Add Listing Flow** (po FAB): bottom sheet wieloetapowy (zdjęcia → kategoria → tytuł/opis → cena → dzielnica → publikuj)

## Struktura plików
```
lib/features/home/ui/temporary_widgets/variants/
  home_variant_a.dart          # Główny ekran z mapą
  home_variant_a/
    map_view.dart              # Widget mapy (Flutter Map / MapLibre)
    district_polygons.dart     # GeoJSON granic dzielnic Lublina
    cluster_layer.dart         # Warstwa klastrowania ogłoszeń
    bottom_sheet_list.dart     # Dolny arkusz z listą
    listing_card.dart          # Karta ogłoszenia w arkuszu
    add_listing_fab.dart       # FAB z animacją
    fake_data.dart             # Fake listings z dzielnicami
    theme.dart                 # ThemeData dla wariantu A
```

## Układ ekranu (wireframe tekstowy)
```
┌─────────────────────────────────────┐
│  Status Bar (transparent)           │
├─────────────────────────────────────┤
│                                     │
│        MAPA LUBLINA                 │
│  ┌─────────────────────────────┐    │
│  │  ██████████████████████████  │    │
│  │  █  ŚRÓDMIEŚCIE  (12)     █  │    │
│  │  █        ●●●●            █  │    │
│  │  ██████████████████████████  │    │
│  │  ██████████████████████████  │    │
│  │  █  SŁAWINEK      (8)     █  │    │
│  │  █        ●●              █  │    │
│  │  ██████████████████████████  │    │
│  │  ██████████████████████████  │    │
│  │  █  WROTKÓW       (5)     █  │    │
│  │  █        ●               █  │    │
│  │  ██████████████████████████  │    │
│  │  ██████████████████████████  │    │
│  │  █  CZUBY         (3)     █  │    │
│  │  █                        █  │    │
│  │  ██████████████████████████  │    │
│  └─────────────────────────────┘    │
│                                     │
│                    ┌──────┐         │
│                    │  +   │  FAB    │
│                    └──────┘         │
├─────────────────────────────────────┤
│  Bottom Sheet (gdy otwarty)         │
│  ┌─────────────────────────────┐    │
│  │  ⋮  ŚRÓDMIEŚCIE (12)        │    │
│  ├─────────────────────────────┤    │
│  │ [📷] Wózek 3w1 Cybex    450zł │    │
│  │     Sławinek • 1.2 km       │    │
│  ├─────────────────────────────┤    │
│  │ [📷] Ubranka 86/92      0zł   │    │
│  │     Centrum • 0.8 km        │    │
│  ├─────────────────────────────┤    │
│  │           ...               │    │
│  └─────────────────────────────┘    │
└─────────────────────────────────────┘
```

## Fake Data
```dart
final fakeDistricts = [
  District(id: 'srodmiescie', name: 'Śródmieście', listingsCount: 12, center: LatLng(51.2465, 22.5684)),
  District(id: 'slawinek', name: 'Sławinek', listingsCount: 8, center: LatLng(51.2342, 22.5123)),
  District(id: 'wrotkow', name: 'Wrotków', listingsCount: 5, center: LatLng(51.2678, 22.5891)),
  District(id: 'czuby', name: 'Czuby', listingsCount: 3, center: LatLng(51.2567, 22.6123)),
  District(id: 'abramowice', name: 'Abramowice', listingsCount: 7, center: LatLng(51.2789, 22.5432)),
];

final fakeListings = [
  Listing(id: '1', title: 'Wózek 3w1 Cybex Priam', price: 450, district: 'slawinek', category: 'Wózki', imageUrl: 'assets/fake/stroller1.jpg', location: LatLng(51.235, 22.515)),
  Listing(id: '2', title: 'Ubranka 86/92 mix', price: 0, district: 'srodmiescie', category: 'Ubrania', imageUrl: 'assets/fake/clothes1.jpg', location: LatLng(51.247, 22.569)),
  Listing(id: '3', title: 'Krzesło do karmienia IKEA', price: 120, district: 'wrotkow', category: 'Sprzęt', imageUrl: 'assets/fake/chair1.jpg', location: LatLng(51.268, 22.590)),
  Listing(id: '4', title: 'Manetka edukacyjna', price: 35, district: 'czuby', category: 'Zabawki', imageUrl: 'assets/fake/mat1.jpg', location: LatLng(51.257, 22.613)),
  Listing(id: '5', title: 'Kocyk bambusowy 2x', price: 0, district: 'abramowice', category: 'Tekstylia', imageUrl: 'assets/fake/blanket1.jpg', location: LatLng(51.279, 22.544)),
];
```

## Nawigacja
- Home (Mapa) → Tap dzielnica/kaster → Bottom Sheet Lista → Tap ogłoszenie → Detail Screen (push)
- Home → FAB → Add Listing Flow (bottom sheet modal, push lub fullscreen)
- Detail Screen → "Kontakt" → Chat/Telefon (placeholder)
- Profile Screen: dostępny z `home_preview_shell.dart` przez przycisk w switcherze

## Główny gest i mikrointerakcje
1. **Pan/Zoom mapy** – natychmiastowy, płynny, bez latchy
2. **Tap na granicę dzielnicy** → highlight konturu (300ms pulse), otwarcie arkusza (slide up 300ms)
3. **Tap na klaster** → zoom do poziomu pojedynczych pinów + otwarcie arkusza
4. **Swipe down na arkuszu** → zamknięcie (slide down 250ms), powrót do mapy
5. **Drag handle arkusza** → partial/full/expanded states
6. **Pull-to-refresh w arkuszu** → odświeżenie listy, light impact
7. **FAB press** → scale 0.95, heavy impact, otwarcie Add Listing Flow

## Sub-ekrany / placeholdery
1. **Detail Screen** – placeholder: `Center(child: Text('Detail Screen – placeholder'))` z AppBar "Szczegóły"
2. **Add Listing Flow** – placeholder: wieloetapowy bottom sheet z `Stepper` lub `PageView`
3. **Profile Screen** – używamy istniejącego `ProfileScreen` z `features/profiles`

## Sposób podpięcia do preview
W `home_variant_registry.dart`:
```dart
import 'variants/home_variant_a.dart';
PreviewVariant(label: 'A', builder: (_) => const HomeVariantAScreen()),
```
W `variant_manifest.md` status A: `pending` → po implementacji `building` → `ready`

## Kryteria akceptacji
- [ ] Mapa ładuje się < 3s, pokazuje granice dzielnic Lublina
- [ ] Tap na dzielnicę otwiera bottom sheet z listą ogłoszeń tej dzielnicy
- [ ] Klastetry pokazują liczbę ogłoszeń, zmieniają kolor/rozmiar wg skali
- [ ] FAB otwiera Add Listing Flow
- [ ] Bottom sheet: swipe down zamyka, drag handle działa, pull-to-refresh działa
- [ ] Fake data: min 5 dzielnic, min 10 ogłoszeń rozmieszczonych realistycznie
- [ ] ThemeData spójne: kolory, typografia, spacing zgodne z planem
- [ ] Haptics: FAB heavy, tap dzielnicy medium, pull-to-refresh light
- [ ] Brak błędów `flutter analyze`
- [ ] Działa na iOS i Android (symulator/emulator)

---

## Hierarchy Contract
**Co jest wizualnie najważniejsze:** Mapa Lublina z granicami dzielnic i klastrowanymi ogłoszeniami – to *jest* interfejs.
**Jak wygląda główne CTA:** FAB prawy dolny, pełne wypełnienie Primary (#FF6B35), ikona +, 56×56, elevation 4, heavy impact.
**Co jest drugorzędne:** Bottom sheet (ukryty domyślnie), nazwa dzielnicy (pojawia się w nagłówku arkusza), status bar.
**Czego styl nie może podbić do tej samej wagi:** Żaden element nie może zasłaniać mapy ani konkurować z FAB. Bottom sheet zawsze pod mapą (z-index). Żadnych kart, feedów, statystyk na wierzchu mapy.

---

## Anti-Noise
- **Nie dodaj:** AppBar, żadnych statystyk, profilu użytkownika, wyszukiwarki na wierzchu mapy, chipów kategorii, paginacji, bannerów.
- **Ograniczenie tekstu:** Tylko nazwa dzielnicy (w arkuszu) + tytuł/cena/odległość w karcie. Zero opisów, zero "przeczytaj więcej".
- **Styl wspiera fokus:** Mapa *jest* treścią. Kolor klastrów (Primary) kieruje wzrok. FAB w Primary – jedyny element z pełnym wypełnieniem.
- **Różnica od pozostałych:** B – to feed (scroll), C – to kafelki akcji. A to *mapa* – przestrzeń, nie lista. Gest to pan/zoom, nie scroll.

---

## Anty-Klon
- **W czym różni się od B (Feed):** B to lista + chipy dzielnic; A to mapa przestrzennia. B ma ciągły scroll; A ma pan/zoom. B pokazuje "co nowego"; A pokazuje "co blisko".
- **W czym różni się od C (Akcje):** C to 3 duże kafelki; A to mapa. C to dashboard zadań; A to eksploracja przestrzenna.
- **Czego celowo nie robi:** Nie pokazuje feedu ogłoszeń domyślnie. Nie ma kategorii jako głównego widoku. Nie wymusza scrollowania. Nie ma "moich ogłoszeń" na Home.
- **Gest do zaimplementowania:** Pan/zoom mapy + tap na dzielnicę/kaster → bottom sheet. Musi działać płynnie 60fps, bez latchy, z haptics na tap.

---

## Don't Make Me Think
- **Co user widzi jako pierwsze:** Mapę swojego miasta z podświetloną dzielnicą, w której jest (GPS) lub ostatnio wybrano.
- **Co user robi jako pierwsze:** Rusza mapą palcem albo tapa swoją dzielnicę.
- **Co celowo ukrywam poza Home:** Wyszukiwarkę, filtry, moje ogłoszenia, ustawienia, profil, statystyki, historię – wszystko w Profile Screen lub w Add Listing Flow.
# Home Variant C – Szybkie Działanie

## Cel wariantu
Task-oriented Home: 3 duże kafelki pokrywające 90% intencji mammy. Zero scrollowania, zero przeglądania "po prostu". Wejdź → wybierz akcję → zrób → wyjdź.

## Opisowa nazwa
Szybkie Działanie

## Dlaczego pasuje do tej apki
Mammy są zajęte. Często otwierają apkę z jednym celem: "chcę coś sprzedać", "szukam wózka", "potrzebuję porady". Trzy kafelki rozwiązują to bez szumu. Home to *rozgrzewka*, nie miejsce spędzania czasu.

## Archetyp, gęstość, pierwszy fokus
- Archetyp: Action Dashboard
- Gęstość: Bardzo niska (3 kafelki + kontekst)
- Pierwszy fokus wzroku: Trzy wielkie kafelki na środku ekranu: "🔍 Szukam", "📦 Daję", "🆘 Potrzebuję"

## Główne CTA
Każdy kafelek *jest* CTA – pełne wypełnienie, 100% szerokości (minus padding), heavy impact haptics. Zero dodatkowych przycisków.

## Visual Direction
- Wysoki kontrast, duża typografia, minimalizm
- Płaskie superficy (elevation 0), ostre rogi (0-4px) lub minimalne zaokrąglenie (8px)
- Kolory akcji jako tło kafelków (nie akcenty)
- `google_fonts`: `Space Grotesk` (display, w700) + `IBM Plex Sans` (body, w400-500)
- Monochromatyczne tło (Surface), kafelki w Primary/Secondary/Tertiary

## ThemeData Notes
- `ColorScheme.fromSeed(seedColor: Color(0xFF1A1A1A), brightness: Brightness.light)` – czarny seed dla wysokiego kontrastu
- `Primary`: #1A1A1A (prawie czarny – kafelek "Szukam")
- `Secondary`: #FF6B35 (koralowy – kafelek "Daję")
- `Tertiary`: #2E7D32 (ciemna zieleń – kafelek "Potrzebuję")
- `Surface`: #FFFFFF
- `SurfaceVariant`: #F5F5F5
- `OnPrimary`: #FFFFFF
- `OnSecondary`: #FFFFFF
- `OnTertiary`: #FFFFFF
- `OnSurface`: #1A1A1A
- `Outline`: #E0E0E0
- Fonty: `Space Grotesk` (headings, w700, tracking +0.5) + `IBM Plex Sans` (body, w400)
- `CardTheme` (dla kafelków): elevation 0, shape: RoundedRectangleBorder(8), color: respective action color
- `TextTheme`: displayLarge: Space Grotesk 48/56, w700; headlineMedium: Space Grotesk 24/32, w700; titleLarge: IBM Plex Sans 18/24, w500; bodyLarge: IBM Plex Sans 16/24, w400

## Paleta kolorów
| Rola | Light |
|------|-------|
| Primary (Szukam) | #1A1A1A |
| On Primary | #FFFFFF |
| Secondary (Daję) | #FF6B35 |
| On Secondary | #FFFFFF |
| Tertiary (Potrzebuję) | #2E7D32 |
| On Tertiary | #FFFFFF |
| Surface | #FFFFFF |
| Surface Variant | #F5F5F5 |
| On Surface | #1A1A1A |
| Outline | #E0E0E0 |
| Divider | #E0E0E0 |
| Disabled | #9E9E9E |

## Typografia
- Display Large (etykieta kafelka): Space Grotesk 32/40, w700, tracking +0.5, color: OnPrimary/OnSecondary/OnTertiary
- Headline Medium (podtytuł kafelka): Space Grotesk 18/24, w500, opacity 0.8
- Body Large (kontekst w bottom sheecie): IBM Plex Sans 16/24, w400
- Label Large (przyciski w sheetach): IBM Plex Sans 16/24, w600

## Komponenty i spacing
- Grid: 8px base unit (większe oddechy)
- Padding ekranu: 24px (wszystkie boki)
- Gap między kafelkami: 16px
- Kafelki: wysokość 140px, szerokość 100% (minus 24px padding), border-radius 8px
- Padding wewnątrz kafelka: 24px
- Bottom sheet: padding 24px, górne rogi 24px
- Przyciski w sheetach: wysokość 56px, pełna szerokość, border-radius 8px

## Kształty, głębia, motion
- Kształty: płaskie, ostre (8px), brak cieni na kafelkach
- Głębia: Surface (0) → Kafelki (1, płaskie na Surface) → Bottom Sheet (2, elevation 8)
- Motion:
  - Tap kafelek → bottom sheet: slide up 250ms, Curves.easeOutCubic
  - Zamknięcie sheetu: swipe down / tap tło → slide down 200ms, Curves.easeInCubic
  - Kafelki press: scale 0.98 (bardzo subtelnie), heavy impact
  - Pojawianie się Home: staggered 80ms/kafelek, fade + scale 0.95→1.0
  - Przyciski w sheetach: scale 0.97, medium impact

## Treatment głównego CTA
**Kafelki SĄ CTA** – każdy kafelek to pełnowymiarowa akcja:
- Kafelek 1 "🔍 Szukam": Primary bg (#1A1A1A), OnPrimary text, ikona lupy 28px
- Kafelek 2 "📦 Daję": Secondary bg (#FF6B35), OnSecondary text, ikona paczki 28px
- Kafelek 3 "🆘 Potrzebuję": Tertiary bg (#2E7D32), OnTertiary text, ikona serca/pomocy 28px
- Press: scale 0.98, heavy impact, otwarcie odpowiedniego bottom sheeta
- Disabled state (jeśli np. niezalogowana): opacity 0.5, brak haptics, nadal widoczny

## Informacje na Home
1. **Nagłówek** (opcjonalny, subtelny): "Dziecięcy Lublin" + ikona profilu (push do Profile)
2. **Trzy kafelki akcji** (środek ekranu, columna):
   - 🔍 **Szukam** – "Znajdziesz wózek, ubranka, zabawki w swojej dzielnicy"
   - 📦 **Daję** – "Dodaj ogłoszenie w 2 minuty. Zdjęcie, kategoria, dzielnica, gotowe."
   - 🆘 **Potrzebuję** – "Zapytaj inne Mamy. Porady, wsparcie, polecenia lekarzy."
3. **Stopka** (subtelna): wersja app, link do regulaminu

## Informacje na sub-ekrany / bottom sheety
- **Sheet "Szukam"** (po kafelku 1):
  - Nagłówek: "Co szukasz?" + drag handle
  - Chipy kategorii: Wózki, Ubrania, Sprzęt, Zabawki, Foteliki, Inne
  - Chipy dzielnic: Moja dzielnica, Wszystkie, lista dzielnic
  - Przycisk: "Pokaż wyniki" → Lista wyników (placeholder, push)
  - Szybkie linki: "Wszystko w mojej dzielnicy", "Tylko za darmo", "Najnowsze"
- **Sheet "Daję"** (po kafelku 2):
  - Wieloetapowy flow: Zdjęcia (min 1, max 6) → Kategoria → Tytuł + opis → Cena / Za darmo → Dzielnica → Publikuj
  - Progress indicator na górze (4 kroki)
  - Każdy krok: walidacja, przycisk "Dalej" (disabled dopóki niepełny)
- **Sheet "Potrzebuję"** (po kafelku 3):
  - Nagłówek: "O co chodzi?"
  - Pole tekstowe (multiline, TextCapitalization.sentences, autofocus)
  - Chipy tematów: Zdrowie, Rozwoj, Zakupy, Logistyka, Inne
  - Przycisk: "Zapytaj Mammy" → Lista pytań (placeholder)
  - Szybkie szablony: "Gdzie kupić...", "Kto poleci...", "Jak poradzić sobie z..."

## Struktura plików
```
lib/features/home/ui/temporary_widgets/variants/
  home_variant_c.dart              # Główny ekran 3 kafelków
  home_variant_c/
    action_tile.dart               # Widget kafelka akcji (reusable)
    search_sheet.dart              # Bottom sheet "Szukam"
    give_sheet.dart                # Bottom sheet "Daję" (wieloetapowy)
    help_sheet.dart                # Bottom sheet "Potrzebuję"
    fake_data.dart                 # Fake categories, districts
    theme.dart                     # ThemeData dla wariantu C
    result_list_placeholder.dart   # Placeholder listy wyników
```

## Układ ekranu (wireframe tekstowy)
```
┌─────────────────────────────────────┐
│  Status Bar                         │
├─────────────────────────────────────┤
│                                     │
│        Dziecięcy Lublin        👤   │  ← Subtelny nagłówek
│                                     │
│  ┌─────────────────────────────┐    │
│  │  🔍  SZUKAM                 │    │  ← Kafelek 1: Primary bg
│  │  Znajdziesz wózek, ubranka, │    │
│  │  zabawki w swojej dzielnicy│    │
│  └─────────────────────────────┘    │
│                                     │  16px gap
│  ┌─────────────────────────────┐    │
│  │  📦  DAJĘ                   │    │  ← Kafelek 2: Secondary bg
│  │  Dodaj ogłoszenie w 2 min.  │    │
│  │  Zdjęcie, kategoria, dzielnica│   │
│  └─────────────────────────────┘    │
│                                     │  16px gap
│  ┌─────────────────────────────┐    │
│  │  🆘  POTRZEBUJĘ             │    │  ← Kafelek 3: Tertiary bg
│  │  Zapytaj inne Mamy. Porady, │    │
│  │  wsparcie, polecenia lekarzy│    │
│  └─────────────────────────────┘    │
│                                     │
│           v1.0  ·  regulamin        │  ← Subtelna stopka
├─────────────────────────────────────┤
│  Bottom Sheet (gdy otwarty)         │
│  ┌─────────────────────────────┐    │
│  │  ⋮  Co szukasz?             │    │
│  ├─────────────────────────────┤    │
│  │  🏷️ Wózki  Ubrania  Sprzęt  │    │  ← Chipy kategorii
│  │  🏷️ Zabawki  Foteliki  Inne │    │
│  ├─────────────────────────────┤    │
│  │  📍 Moja dzielnica          │    │  ← Chipy dzielnic
│  │  📍 Wszystkie dzielnice     │    │
│  │  📍 Sławinek  Wrotków  ...  │    │
│  ├─────────────────────────────┤    │
│  │  ┌─────────────────────┐    │    │
│  │  │   POKAŻ WYNIKI      │    │    │  ← Przycisk CTA
│  │  └─────────────────────┘    │    │
│  ├─────────────────────────────┤    │
│  │  Szybko: W mojej dzielnicy  │    │
│  │  Szybko: Tylko za darmo     │    │
│  │  Szybko: Najnowsze          │    │
│  └─────────────────────────────┘    │
└─────────────────────────────────────┘
```

## Fake Data
```dart
final actionTiles = [
  ActionTile(
    id: 'search',
    label: 'SZUKAM',
    subtitle: 'Znajdziesz wózek, ubranka, zabawki w swojej dzielnicy',
    icon: Icons.search,
    color: Color(0xFF1A1A1A),
    onTap: () => openSearchSheet(),
  ),
  ActionTile(
    id: 'give',
    label: 'DAJĘ',
    subtitle: 'Dodaj ogłoszenie w 2 minuty. Zdjęcie, kategoria, dzielnica, gotowe.',
    icon: Icons.inventory_2,
    color: Color(0xFFFF6B35),
    onTap: () => openGiveSheet(),
  ),
  ActionTile(
    id: 'help',
    label: 'POTRZEBUJĘ',
    subtitle: 'Zapytaj inne Mamy. Porady, wsparcie, polecenia lekarzy.',
    icon: Icons.favorite_border,
    color: Color(0xFF2E7D32),
    onTap: () => openHelpSheet(),
  ),
];

final searchCategories = ['Wózki', 'Ubrania', 'Sprzęt', 'Zabawki', 'Foteliki', 'Inne'];
final searchDistricts = ['Moja dzielnica', 'Wszystkie', 'Śródmieście', 'Sławinek', 'Wrotków', 'Czuby', 'Abramowice'];
final quickLinks = ['W mojej dzielnicy', 'Tylko za darmo', 'Najnowsze'];

final helpTopics = ['Zdrowie', 'Rozwój', 'Zakupy', 'Logistyka', 'Inne'];
final helpTemplates = ['Gdzie kupić...', 'Kto poleci...', 'Jak poradzić sobie z...'];
```

## Nawigacja
- Home (3 kafelki) → Tap kafelek → Bottom Sheet (modal)
- Sheet "Szukam" → "Pokaż wyniki" → Result List (push, placeholder)
- Sheet "Daję" → kroki → Publikuj → Toast "Opublikowano!" → zamknij sheet → Home
- Sheet "Potrzebuję" → "Zapytaj Mammy" → Questions List (push, placeholder)
- Profile Screen: push z ikony profilu w nagłówku

## Główny gest i mikrointerakcje
1. **Tap kafelek** → slide up bottom sheet 250ms, heavy impact
2. **Swipe down / tap tło sheetu** → slide down 200ms
3. **W sheetach:** tap chip → toggle (light impact), tap przycisk → medium impact
4. **W "Daję" flow:** walidacja na każdym kroku, "Dalej" disabled→enabled animacja opacity
5. **Staggered entrance:** 3 kafelki pojawiają się po 80ms, fade + scale 0.95→1.0
6. **Drag handle sheetu** → partial/full states

## Sub-ekrany / placeholdery
1. **Result List Placeholder** – `Center(child: Text('Lista wyników – placeholder'))` z AppBar "Wyniki"
2. **Questions List Placeholder** – `Center(child: Text('Pytania Mam – placeholder'))` z AppBar "Pytania"
3. **Profile Screen** – istniejący

## Sposób podpięcia do preview
W `home_variant_registry.dart`:
```dart
import 'variants/home_variant_c.dart';
PreviewVariant(label: 'C', builder: (_) => const HomeVariantCScreen()),
```
W `variant_manifest.md` status C: `pending` → `building` → `ready`

## Kryteria akceptacji
- [ ] Home ładuje się natychmiast, pokazuje 3 kafelki na środku
- [ ] Każdy kafelek: etykieta, podtytuł, ikona, kolor tła, heavy impact
- [ ] Tap kafelek → bottom sheet slide up 250ms
- [ ] Sheet "Szukam": chipy kategorii + dzielnic, przycisk "Pokaż wyniki"
- [ ] Sheet "Daję": 4-krokowy flow z progress indicator, walidacja, "Dalej" enabled/disabled
- [ ] Sheet "Potrzebuję": pole tekstowe + chipy tematów + szablony + "Zapytaj Mammy"
- [ ] Swipe down zamyka sheet
- [ ] Staggered entrance kafelków 80ms
- [ ] Fake data: kategorie, dzielnice, tematy, szablony
- [ ] ThemeData: wysoki kontrast, Space Grotesk + IBM Plex Sans, płaskie kafelki
- [ ] Haptics: kafelki heavy, chipy light, przyciski medium
- [ ] Brak scrollowania na Home
- [ ] Brak błędów `flutter analyze`
- [ ] Działa na iOS i Android

---

## Hierarchy Contract
**Co jest wizualnie najważniejsze:** Trzy kafelki akcji – równa waga, równa wielkość, pośrodku ekranu.
**Jak wygląda główne CTA:** Kafelki *są* CTA. Pełne wypełnienie kolorem akcji (Primary/Secondary/Tertiary), biały tekst, 100% szerokości, heavy impact.
**Co jest drugorzędne:** Nagłówek "Dziecięcy Lublin", ikona profilu, stopka. W sheetach: chipy, pola, przyciski – hierarchia standardowa.
**Czego styl nie może podbić do tej samej wagi:** Żaden element nie może konkurować z kafelkami. Żadnych dodatkowych przycisków, FAB, feedów, map. Home kończy się na 3 kafelkach.

---

## Anti-Noise
- **Nie dodaj:** Żadnego scrollowania na Home. Żadnego feedu, mapy, statystyk, wyszukiwarki, chipów, bannerów, "moich ogłoszeń", powiadomień.
- **Ograniczenie tekstu:** Etykieta kafelek (1 słowo), podtytuł (1 zdanie). W sheetach: placeholdery w polach, chipy 1-2 słowa, przyciski 1-2 słowa.
- **Styl wspiera fokus:** Wysoki kontrast, duża typografia, puste przestrzenie (whitespace) wokół kafelków. Kolor = akcja.
- **Różnica od pozostałych:** A to mapa (eksploracja), B to feed (przeglądanie). C to *wykonanie zadania* – w i out.

---

## Anty-Klon
- **W czym różni się od A (Mapa):** A to przestrzeń do eksploracji; C to dashboard zadań. A ma pan/zoom; C ma tap. A pokazuje "co blisko"; C pyta "co robisz".
- **W czym różni się od B (Feed):** B to ciągły scroll treści; C to 3 statyczne kafelki. B to "co nowego"; C to "co chcę zrobić". B buduje nawias; C oszczędza czas.
- **Czego celowo nie robi:** Nie służy do przeglądania ofert "po prostu tak". Nie pokazuje listy ogłoszeń domyślnie. Nie ma nawigacji dolnej. Nie ma ciągłego scrollowania.
- **Gest do zaimplementowania:** Tap na kafelek → bottom sheet. Każdy kafelek otwiera inny sheet. Musi działać z heavy impact, 250ms slide, swipe-down zamykanie.

---

## Don't Make Me Think
- **Co user widzi jako pierwsze:** Trzy wielkie kolorowe kafelki: SZUKAM / DAJĘ / POTRZEBUJĘ.
- **Co user robi jako pierwsze:** Tapa ten, który pasuje do jej intencji w tej chwili.
- **Co celowo ukrywam poza Home:** Wszystko inne. Przeglądanie ofert → w Sheet "Szukam". Dodawanie → w Sheet "Daję". Społeczność → w Sheet "Potrzebuję". Profil, ustawienia, historia → w Profile Screen.
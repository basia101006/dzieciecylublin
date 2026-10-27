# DESIGN.md - Home: Category Grid (wariant A)

Dokument przekazania kierunku wizualnego dla kolejnych ekranów aplikacji „Dziecięcy Lublin".
Źródło: `lib/features/home/ui/simple_home_screen.dart` (wdrożony wariant A - Category Grid with Priority Tabs) oraz `docs/working/02_home/plans/home_variant_a.md`.

## Kierunek wizualny
Prosty, spokojny marketplace bez ozdobników. Home to wyłącznie 10 kategorii rozłożonych na całej szerokości ekranu, bez nagłówka i bez tekstów wprowadzających. Użytkownik od razu widzi, gdzie może kliknąć, a Platforma Sprzedażowa jest pierwszą kategorią w kolejności. Cały akcent wizualny opiera się na jednym kolorze (niebieski) i ikonach, co daje spójność i brak szumu.

## Kolory
- Akcent główny / tła kategorii: niebieski `Colors.blue` (#2196F3).
- Tekst na akcencie: biały (#FFFFFF).
- Tło ekranu Home: domyślne jasne (`Scaffold`).
- Tło ekranów treści (np. Platforma Sprzedażowa): #F7F8FA.
- Powierzchnie kart i pól: białe (#FFFFFF).
- Tekst główny: `Colors.black87`.
- Tekst pomocniczy / meta: `Colors.grey` (#9E9E9E).
- Cień kart: `Color(0x11000000)`.
- Tło kafla ikony oferty: `Colors.blue.shade50`.

Uwaga: plan A proponował brąz (#5D4037) jako primary; implementacja świadomie ujednoliciła akcent na niebieski dla wszystkich kategorii.

## Typografia
Domyślna typografia Fluttera (Roboto), bez custom fontu.
- Etykieta kategorii na Home: 18px, `FontWeight.w600`, biały.
- Tytuł AppBar (ekrany treści): 18px, `FontWeight.w600`, `black87`.
- Nagłówek sekcji: 16px, `FontWeight.w700`, `black87`.
- Tytuł oferty: 15px, `FontWeight.w600`, `black87`.
- Cena: 15px, `FontWeight.w700`, niebieski.
- Meta (odległość/dzielnica): 12px, `Colors.grey`.
- Tekst pomocniczy w dialogu: 12px, `Colors.grey`.

## Spacing
- Home: `Wrap` `spacing: 16`, `runSpacing: 16`, wyśrodkowany.
- Kafel kategorii: padding poziomy 28, pionowy 14.
- Ekrany treści: padding strony 16.
- Odstępy sekcji: 20 (po wyszukiwarce), 12 (po nagłówku sekcji), 16 (po filtrach).
- Karta oferty: padding 12, margines dolny 12, odstęp ikona→treść 12.
- Kafel ikony oferty: 64x64, radius 12.
- Drobne odstępy w wierszach: 4 i 8.

## Komponenty
- Kafel kategorii: `Chip` z ikoną i etykietą, zawinięty w `InkWell`.
- Pasek wyszukiwania: `TextField` (prefix `Icons.search`, suffix `Icons.camera_alt_outlined`).
- Ikona powiadomień: `IconButton` w białym kole.
- Filtry odległości: `Chip` (2 km / 5 km / 10 km).
- Karta ogłoszenia: biały `Container` z ikoną, tytułem, ceną i lokalizacją.
- Dolna nawigacja: `BottomNavigationBar` (Obserwowane, Dodaj ogłoszenie, Czat, Profil).
- Dialog opcji: `AlertDialog` z klikalnymi wierszami (`_DialogOption`).

Mapowanie ikon kategorii:
- Platforma Sprzedażowa: `Icons.trending_up`
- Atrakcje: `Icons.star`
- Wydarzenia: `Icons.calendar_today`
- Edukacja: `Icons.school`
- Sklepy Stacjonarne: `Icons.store`
- Pogaduchy: `Icons.chat`
- Opieka Zdrowotna: `Icons.medical_services`
- Korepetycje: `Icons.person`
- Zajęcia Dodatkowe: `Icons.autorenew`
- Nianie: `Icons.child_care`

## Kształty, głębia i motion
- Kafle kategorii: `BorderRadius.circular(32)` (pill), bez własnego cienia, ripple z `InkWell`.
- Karty ofert: radius 16, cień `Color(0x11000000)`, blur 8, offset (0, 2).
- Pole wyszukiwania: radius 28, bez obramowania, białe wypełnienie.
- Kafel ikony oferty: radius 12.
- Wiersz opcji dialogu: `InkWell` z radius 12.
- Motion: wyłącznie natywny ripple Material i domyślne przejście `MaterialPageRoute`; brak custom animacji.

## Mikrointerakcje
- Tap w „Platforma Sprzedażowa” → dialog Sprzedam / Oddam / Kupię.
- Tap w „Sprzedam” → zamknięcie dialogu i `Navigator.push` na ekran sprzedaży.
- Tap w „Oddam” / „Kupię” → zamknięcie dialogu (na razie bez dalszej akcji).
- Tap w ikonę aparatu i powiadomień → placeholdery (`onPressed: () {}`).
- Wybór w dolnej nawigacji → niebieski kolor aktywnej pozycji.

## Primary focus
Pierwszy kafel w kolejności: **Platforma Sprzedażowa**. Kolejność i pozycja (pierwszy element `Wrap`) budują priorytet, bo wszystkie kafle mają ten sam niebieski kolor.

## Primary CTA
Kafel „Platforma Sprzedażowa” → dialog wyboru trybu → „Sprzedam” → ekran z wyszukiwarką i ogłoszeniami. Docelowo „Dodaj ogłoszenie” w dolnej nawigacji będzie osobnym CTA dodawania.

## CTA treatment
- Główne wejście: niebieski pill (radius 32), biała ikona + biała etykieta 18px w600.
- Akcje w dialogu: pełne wiersze z tytułem (16px bold) i opisem (12px grey), ripple.
- Akcje w dolnej nawigacji: ikona + etykieta, aktywna pozycja niebieska.

## Hierarchy contract
1. Najważniejsze: Platforma Sprzedażowa jako pierwszy kafel kategorii.
2. Drugorzędne: pozostałe 9 kafli kategorii.
3. Na ekranie sprzedaży: wyszukiwarka → powiadomienia → ogłoszenia z okolicy → dolna nawigacja.
4. Do tej samej wagi nie podbijamy: nagłówków, banerów, dodatkowych kart ani dekoracji.

## Secondary surfaces
- Dialog Sprzedam / Oddam / Kupię.
- Ekran Platformy Sprzedażowej: wyszukiwarka (z wyszukiwaniem po zdjęciu), powiadomienia, lista ogłoszeń z okolicy, filtry odległości, dolna nawigacja.
- Docelowe miejsca z dolnej nawigacji: Obserwowane, Dodaj ogłoszenie, Czat, Profil (obecnie placeholdery).

## Anti-noise rules
- Brak nagłówka „Dziecięcy Lublin” na Home — usunięty świadomie.
- Brak tekstu „dostępne kategorie” i innych opisów wprowadzających.
- Jeden kolor akcentu (niebieski) dla wszystkich kategorii; bez wielokolorowego chaosu.
- Etykiety kategorii maksymalnie 1–2 słowa.
- Brak dodatkowych banerów, kart i ozdobników na Home.
- Nie dodawaj elementów o tej samej wadze wizualnej co kategorie.

## Czego nie robić na kolejnych ekranach
- Nie przywracać nagłówka ani banerów na Home.
- Nie wprowadzać drugiego koloru akcentu konkurującego z niebieskim.
- Nie budować dashboardów ani wielu kart o równej wadze.
- Nie dodawać ciężkich cieni i ozdobników bez funkcji.
- Nie hardcodować tekstów widocznych dla użytkownika na ekranach produkcyjnych — używać ARB i `context.l10n` (obecny sandbox/preview jest wyjątkiem).

## Zasady dla kolejnych ekranów
- Akcent: niebieski #2196F3; powierzchnie białe; tło treści #F7F8FA.
- Promienie: kafle/pille 32, karty 16, pola wyszukiwania 28, kafle ikon 12.
- Typografia: skala z sekcji „Typografia”; bez custom fontu.
- Ikony kategorii: mapowanie z sekcji „Komponenty”.
- Wzorzec wyszukiwarki: pole z ikoną lupy + ikoną aparatu (szukanie po zdjęciu), powiadomienia po prawej.
- Wzorzec listy: karta z kaflą ikony 64x64, tytuł, cena (niebieska), lokalizacja.
- Dolna nawigacja dla sekcji marketplace: Obserwowane / Dodaj ogłoszenie / Czat / Profil.
- Formularze: `SafeArea`, scroll, dismiss keyboard, walidacja inline.
- Stan początkowy: `initial` + `loading`, błąd inline jako `SelectableText`, `retry()`.
- Light Mode tylko; Dark Mode dopiero jako feature Pro.

## Wytyczne przyszły Dark Mode (feature Pro)
- Tło: #121212, powierzchnie: #1E1E1E.
- Akcent: niebieski #2196F3 lub jaśniejszy #64B5F6 dla kontrastu.
- Tekst: biały 87% dla głównego, 60% dla pomocniczego.
- Zachować te same promienie, spacing i rozmiary typografii.
- Zamiast cieni stosować subtelne obramowania powierzchni.
- Kafle kategorii: niebieskie tło z białym tekstem (bez zmian).
- Zapewnić kontrast min. WCAG AA.

# DESIGN.md - Home: trzy tryby marketplace

Dokument przekazania kierunku wizualnego dla kolejnych ekranów aplikacji „Dziecięcy Lublin".
Źródło: `lib/features/home/ui/home_screen.dart` (Home z trzema trybami) oraz `docs/working/02_home/plans/home_variant_a.md`.

## Kierunek wizualny
Prosty, spokojny marketplace bez ozdobników. Home to wyłącznie trzy duże, czytelne wejścia: Sprzedam, Oddam, Kupię. Bez nagłówka, tekstów wprowadzających, badge'y „wkrótce" i blokad. Kliknięcie od razu otwiera feed w wybranym trybie. Cały akcent wizualny opiera się na jednym kolorze (niebieski) i ikonach, co daje spójność i brak szumu.

## Kolory
- Akcent główny: niebieski `Colors.blue` (#2196F3).
- Tło ekranu Home: domyślne jasne (`Scaffold`).
- Tło ekranów treści: #F7F8FA.
- Powierzchnie kart i pól: białe (#FFFFFF).
- Tekst główny: `Colors.black87`.
- Tekst pomocniczy / meta: `Colors.grey` (#9E9E9E).
- Cień kart: `Color(0x11000000)`.
- Tło kafla ikony trybu i oferty: `Colors.blue.shade50`.

## Typografia
Domyślna typografia Fluttera (Roboto), bez custom fontu.
- Tytuł trybu na Home: 18px, `FontWeight.w700`, `black87`.
- Opis trybu na Home: 13px, `Colors.grey`.
- Tytuł AppBar (ekrany treści): 18px, `FontWeight.w600`, `black87`.
- Nagłówek sekcji: 16px, `FontWeight.w700`, `black87`.
- Tytuł oferty: 15px, `FontWeight.w600`, `black87`.
- Cena: 15px, `FontWeight.w700`, niebieski.
- Meta (dzielnica): 12px, `Colors.grey`.

## Spacing
- Home: padding strony 20 (góra 24, dół 32), przerwa między trybami 16, maks. szerokość treści 520.
- Kafel trybu: padding 20, ikona 56x56, odstęp ikona→treść 16.
- Ekrany treści: padding strony 16.
- Odstępy sekcji: 20 (po wyszukiwarce), 12 (po nagłówku sekcji), 16 (po filtrach).
- Karta oferty: padding 12, margines dolny 12, odstęp ikona→treść 12.
- Kafel ikony oferty: 64x64, radius 12.
- Drobne odstępy w wierszach: 4 i 8.

## Komponenty
- Kafel trybu (`_ModeCard`): biała karta z ikoną w niebieskim kaflu, tytułem, opisem i chevronem; `InkWell` na całej powierzchni.
- Pasek wyszukiwania: `TextField` (prefix `Icons.search`, suffix `Icons.camera_alt_outlined`).
- Ikona powiadomień: `IconButton` w białym kole.
- Karta ogłoszenia: biały `Container` z ikoną, tytułem, ceną i lokalizacją.
- Dolna nawigacja: `BottomNavigationBar` (Obserwowane, Dodaj ogłoszenie, Czat, Profil).

Mapowanie ikon trybów:
- Sprzedam: `Icons.sell_outlined`
- Oddam: `Icons.volunteer_activism_outlined`
- Kupię: `Icons.shopping_bag_outlined`

## Kształty, głębia i motion
- Kafle trybów: radius 20, cień `Color(0x11000000)`, blur 8, offset (0, 2), ripple z `InkWell`.
- Kafle ikon: radius 16.
- Karty ofert: radius 16, cień `Color(0x11000000)`, blur 8, offset (0, 2).
- Pole wyszukiwania: radius 28, bez obramowania, białe wypełnienie.
- Kafel ikony oferty: radius 12.
- Motion: wyłącznie natywny ripple Material i domyślne przejście `MaterialPageRoute`; brak custom animacji.

## Mikrointerakcje
- Tap w „Sprzedam" → `Navigator.push` na feed sprzedaży.
- Tap w „Oddam" → feed darmowych ogłoszeń.
- Tap w „Kupię" → feed ogłoszeń „szukam".
- Tap w ikonę aparatu i powiadomień → placeholdery (`onPressed: () {}`).
- Wybór w dolnej nawigacji → niebieski kolor aktywnej pozycji.

## Primary focus
Trzy tryby mają równą wagę wizualną i tę samą wysokość; kolejność Sprzedam → Oddam → Kupię odpowiada głównym flow marketplace.

## Primary CTA
Kafel „Sprzedam" → od razu feed sprzedaży. „Dodaj ogłoszenie" w dolnej nawigacji pozostaje osobnym CTA dodawania.

## CTA treatment
- Wejście trybu: pełna biała karta (ripple), niebieska ikona, tytuł 18px w700, opis 13px grey, chevron po prawej.
- Akcje w dolnej nawigacji: ikona + etykieta, aktywna pozycja niebieska.

## Hierarchy contract
1. Najważniejsze: trzy tryby marketplace.
2. Na ekranie sprzedaży: wyszukiwarka → powiadomienia → ogłoszenia z okolicy → dolna nawigacja.
3. Do tej samej wagi nie podbijamy: nagłówków, banerów, dodatkowych kart ani dekoracji.

## Secondary surfaces
- Ekran marketplace: wyszukiwarka (z wyszukiwaniem po zdjęciu), powiadomienia, lista ogłoszeń z okolicy, filtry, dolna nawigacja.
- Miejsca z dolnej nawigacji: Obserwowane, Dodaj ogłoszenie, Czat, Profil.

## Anti-noise rules
- Brak nagłówka „Dziecięcy Lublin" na Home — usunięty świadomie.
- Brak tekstu „dostępne kategorie" i innych opisów wprowadzających.
- Brak badge'y „wkrótce", ikon lock i ekranów pośrednich.
- Jeden kolor akcentu (niebieski); bez wielokolorowego chaosu.
- Brak dodatkowych banerów, kart i ozdobników na Home.
- Nie dodawaj elementów o tej samej wadze wizualnej co tryby.

## Czego nie robić na kolejnych ekranach
- Nie przywracać nagłówka ani banerów na Home.
- Nie wprowadzać drugiego koloru akcentu konkurującego z niebieskim.
- Nie budować dashboardów ani wielu kart o równej wadze.
- Nie dodawać ciężkich cieni i ozdobników bez funkcji.
- Nie hardcodować tekstów widocznych dla użytkownika na ekranach produkcyjnych — używać ARB i `context.l10n`.

## Zasady dla kolejnych ekranów
- Akcent: niebieski #2196F3; powierzchnie białe; tło treści #F7F8FA.
- Promienie: kafle trybów 20, karty 16, pola wyszukiwania 28, kafle ikon 12–16.
- Typografia: skala z sekcji „Typografia"; bez custom fontu.
- Wzorzec wyszukiwarki: pole z ikoną lupy + ikoną aparatu (szukanie po zdjęciu), powiadomienia po prawej.
- Wzorzec listy: karta z kaflą ikony 64x64, tytuł, cena (niebieska), lokalizacja.
- Dolna nawigacja dla sekcji marketplace: Obserwowane / Dodaj ogłoszenie / Czat / Profil.
- Formularze: `SafeArea`, scroll, dismiss keyboard, walidacja inline.
- Stan początkowy: `initial` + `loading`, błąd inline jako `SelectableText`, `retry()`.
- Light Mode tylko.

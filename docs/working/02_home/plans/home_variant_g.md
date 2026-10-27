# Home Variant G - List View Priority with Hamburger Menu

## Cel wariantu
Tradycyjna lista ofert pionowa z menu hamburgerowym w lewym górnym rogu dla dostępu do pozostałych funkcji (kategorie, profil, ustawienia). Platforma Sprzedażowa jako pierwsza oferta na liście.

## Opisowa nazwa wariantu
List View Priority with Hamburger Menu

## Dlaczego pasuje do tej apki
Lista ofert to najprostszy i najszybszy sposób pokazania dostępnych rzeczy. Użytkownicy aplikacji marketplace są przyzwyczajeni do przewijania list. Menu hamburgerowe zapewnia dostęp do wszystkich 10 kategorii bez zajmowania miejsca na ekranie głównym. Platforma Sprzedażowa jako pierwsza oferta na liście natychmiast komunikuje, że to jest główny cel aplikacji.

## Archetyp
List / Catalogue

## Gęstość
Wysoka - lista ofert pionowa, ikony na lewo, maksimum treści na ekranie. Użytkownik widzi wiele ofert jednocześnie bez przewijania (visible area zależy od rozdzielczości).

## Pierwszy fokus wzroku
Pierwsza oferta na liście z małym avatarem sprzedającego i podstawowymi danymi (cena, nazwa przedmiotu).

## Główne CTA
"+ Dodaj rzecz" w Fixed position na środku dołu ekranu - zawsze dostępny niezależnie od przewijania listy ofert.

## Visual direction
Czysta lista z akcentowym kolorem dla nowych ofert (oznaczenie "nowość" na liście), linią progresu przewijania, wyróżnione oferty polecane. Efekt "parallax" minimalny lub brak.

## ThemeData notes
- Czysta lista z akcentowym kolorem dla nowych ofert
- Ikony kategorii w menu hamburgerowym po 20px z nazwą tekstową
- Linia progresu przewijania u dołu ekranu

## Paleta kolorów
- Tło listy ofert: #FFFFFF
- Pierwsza oferta (Platforma Sprzedażowa): wyróżnione tło #FFF3E0 (jasny brąz) lub border #FFC107 (żółty)
- Nowe oferty: akcentowy kolor #FFC107 (żółty) na krawędzi oferty
- Menu hamburgerowe: #212121 (czarne ikony), otwarcie #FFFFFF
- "+ Dodaj rzecz": #5D4037 (brązowy), fixed position na środku dołu
- Ikony ofert: #757575 (neutralne)

## Typografia
- Tytuł oferty: 16px, FontWeight.w600, wiersz na liście
- Cena oferty: 14px, FontWeight.bold, na końcu tytułu lub obok
- Nazwa sprzedającego: 12px, FontWeight.normal, kolor #757575, na liście niżej
- Nagłówek "Dziecięcy Lublin": 24px, FontWeight.bold, góra ekranu

## Komponenty i spacing
- Pionowa lista ofert: każdy wiersz wysokości 80px, width: full screen width
- Margines między wierszami: 4px
- Padding poziomy: 16px lewe i prawe
- Ikona oferty po lewym marginesie: 40px wysokość, 40px szerokość
- "+ Dodaj rzecz": fixed position, środek dolnie, wysokość 56px, width: double.infinity
- Menu hamburgerowe: lewy górny róg, ikona trzy kropki (☰), wysokość 48px, width 48px

## Kształty, głębia i motion
- Border radius: 4px dla wierszy listy ofert (delikatne zaokrąglenia)
- Box shadow: brak lub bardzo lekki (0 1px 2px Colors.black12) dla wierszy listy
- Motion:
  - Podświetlenie nowej oferty: fade-in 200ms przy pojawianiu się na liście
  - Expand przy tapping w wiersz oferty: powiększenie wysokości z 80px do 100px na 0.3s
  - Menu hamburgerowe: slide-out 250ms lewej stronie przy otwieraniu
  - "+ Dodaj rzecz" pozostaje Fixed przy przewijaniu (sticky behavior)

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel:
- Kolor tła: #5D4037 (brązowy)
- Kolor tekstu: Colors.white
- FontSize: 18, FontWeight.bold
- Shape: BorderRadius.circular(24)
- Pozycja: Fixed na środcu dołu ekranu
- Behavior: Stays na miejscu przy przewijaniu listy (sticky), nie zakrywa ofert
- Animacja: scale 0.95→1.0 przy najechaniu, quick fade in/out przy pojawianiu się/zniknięciu (gdy użytkownik przewinie w górę)

## Informacje zostawione na Home
- Pionowa lista ofert (widoczny area zależy od rozdzielczości, zazwyczaj 3-5 ofert na start)
- Pierwsza oferta wyróżniona (Platforma Sprzedażowa)
- Menu hamburgerowe w lewym górnym rogu (ikona ☰, dostęp do wszystkich 10 kategorii)
- "+ Dodaj rzecz" na środku dołu (stałe położenie, przewijanie listy nie wpływa na niego)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Menu hamburgerowe → ekran nawigacyjny z wyborem kategorii (Platforma Sprzedażowa, Atrakcje, Wydarzenia itd.)
- Tapping w wiersz oferty → ekran szczegółowy oferty
- "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia
- Bottom sheet po swiping w lewo na wiersz oferty (opcjonalnie: ulubione, raport)

## Struktura plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_g.dart
lib/features/home/ui/widgets/list_view_offers.dart (nowy widget pionowej listy)
lib/features/home/ui/widgets/hamburger_menu.dart (nowy widget menu hamburgerowego)
```

## Układ ekranu
1. Góra lewy róg: Menu hamburgerowe (ikona ☰)
2. Góra środek: Nagłówek "Dziecięcy Lublin" (mniejszy rozmiar, optional)
3. Środek: Pionowa lista ofert (pierwsza oferta Platforma Sprzedażowa wyróżniona)
4. Dół środek: "+ Dodaj rzecz" (fixed position, always visible)

## Fake data
- 10 ofert fake jako wiersze listy (pierwsza to Platforma Sprzedażowa)
- Każda oferta: tytuł, cena, nazwa sprzedającego, mała ikona/avatar
- Pierwsza oferta (Platforma Sprzedażowa) ma wyróżniające tło lub border
- Reszta ofert: standardowy wygląd listy
- Menu hamburgerowe: ikona ☰, otwarcie ekranu nawigacji z kategoriami
- "+ Dodaj rzecz": stały tekst na środku dołu

## Nawigacja
- Tapping w wiersz oferty → ekran szczegółowy oferty
- Tapping w menu hamburgerowe ☰ → rozwijanie się panelu lewego z kategoriami
- Wybór kategorii z menu hamburgerowego → nawigacja do ofert wybranej kategorii
- "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia
- Swipe w lewo na wiersz oferty → bottom sheet (ulubione, raport)

## Główny gest i mikrointerakcje
- Primary gesture: Tapping w wiersz oferty / przewijanie listy
- Micro-interactions:
  - Podświetlenie nowej oferty: fade-in 200ms przy pojawianiu się na liście
  - Expand przy tapping w wiersz oferty: powiększenie z 80px do 100px na 0.3s eased curve
  - Menu hamburgerowe: slide-out 250ms lewej strony, ripple effect przy tapping
  - "+ Dodaj rzecz" pozostaje Fixed przy przewijaniu (ease motion)
  - Po swiping w lewo na wiersz: bottom sheet pojawia się z ikonami ulubione/jak raport

## Sub-ekrany lub placeholdery
- HomeVariantGScreen (preview z listą ofert i hamburgerem)
- Navigation drawer screen (po kliknięcie w hamburger menu)
- Category offers screen (po wyborze kategorii z menu)
- Add listing screen

## Kryteria akceptacji
- [ ] Pionowa lista ofert widoczna na ekranie (co najmniej 3-5 wierszy na start)
- [ ] Pierwsza oferta na liście wyróżniona (Platforma Sprzedażowa - inne tło/border)
- [ ] Menu hamburgerowe widoczne w lewym górnym rogu (ikona ☰)
- [ ] "+ Dodaj rzecz" na środku dołu, widoczny przy przewijaniu (sticky)
- [ ] Tapping w wiersz oferty otwiera ekran szczegółowy
- [ ] Tapping w hamburger menu otwiera panel nawigacyjny
- [ ] "+ Dodaj rzecz" działa przy tapping (przekierowanie do dodawania ogłoszenia)
- [ ] Animacje podświetlania i expandowania są płynne
- [ ] Layout dostosowuje się do różnych szerokości ekranu
- [ ] Tekst i elementy są czytelne na białym tle
- [ ] Brak błędów flutter analyze
- [ ] Menu hamburgerowe otwiera wszystkie 10 kategorii do wyboru

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_g.dart`, klasa `HomeVariantGScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantGScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Stan otwartego drawera trzymany lokalnie (`StatefulWidget` + `setState`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: pierwsza, wyróżniona oferta Platformy Sprzedażowej.
- Główne CTA: pill „+ Dodaj rzecz” w stałej pozycji na dole.
- Drugorzędne: pozostałe wiersze listy i menu hamburgerowe.
- Do tej samej wagi nie podbijamy: nagłówka ani ikony hamburgera.

## Anti-noise
- Wiersze listy bez ciężkich cieni i bez długich opisów — tylko tytuł, cena, sprzedający.
- Kategorie schowane w drawerze, nie na ekranie głównym.
- Fokus wspiera wyróżniony pierwszy wiersz i stałe CTA.
- Różnica od pozostałych: gęsta lista pionowa zamiast siatki, decku czy carouselu.

## Anty-klon
- Różni się od pozostałych listą ofert z nawigacją w hamburgerze.
- Celowo nie robi: kafli kategorii na Home ani poziomego przewijania.
- Gest, który musi działać po implementacji: tap w wiersz oraz otwarcie drawera.

## Don't make me think
- Pierwsze, co user widzi: pierwsza oferta Platformy Sprzedażowej.
- Pierwsze, co ma zrobić: tap w ofertę.
- Celowo ukryte poza Home: 10 kategorii w drawerze, filtry, szczegóły ofert.
# Home Variant F - Mosaic Layout with Categories Center

## Cel wariantu
Układ mozaikowy - wizualnie atrakcyjne przedstawienie ofert w nieregularnym układzie z kategoriami w centrum uwagi. Platforma Sprzedażowa jako centralny element mozaiki.

## Opisowa nazwa wariantu
Mosaic Layout with Categories Center

## Dlaczego pasuje do tej apki
Mozaika wizualnie angażuje użytkownika od pierwszego olharcia - nieregularny układ kafelków tworzy wrażenie "odkrywania" i "przeglądania" zróżnicowanych ofert. Dla aplikacji dziecięcej, gdzie jest wielu sprzedających i varied items, mozaika pokazuje różnorodność bez przeważania jednego rodzaju ofert. Platforma Sprzedażowa w centrum imediatamente komunikuje, że to jest miejsce transakcyjne.

## Archetyp
Visual / Mosaic

## Gęstość
Średnia-wysoka - many small cards w mozaice, kategorie jako nagłówki. Użytkownik widzi wielu sprzedających i varied items jednocześnie, co jest zachętą do przeglądania.

## Pierwszy fokus wzroku
Platforma Sprzedażowa w centrum mozaiki (kafelek wyróżniony większym rozmiarem lub innym kolorem).

## Główne CTA
"+ Dodaj rzecz" jako floating button na dole prawo ekranu, który jest dostępny niezależnie od pozycji w mozaice. Po kliknięcie w kafełkę mozaiki → rozwijanie się oferty z danymi sprzedającego.

## Visual direction
Animacja "wyskakiwania" kafełki przy tapping, efekty cienia dla głębi, nieregularny układ z-assymetrycznymi odstępami między kafelkami. Kategoria centralna ma delikatne świecenie (glow effect).

## ThemeData notes
- Nieregularny układ, kolory kategorii jako akcenty
- Cienie dla głębi wizualnej
- Spójna typografia mimo nieregularnego layoutu

## Paleta kolorów
- Tło ekranu: #FFFFFF lub kremowy #FAFAFA
- Centralna kafełka Platformy Sprzedażowej: wyróżniona kolorem #5D4037 (brązowy) lub ciepłym żółtym #FFB300
- Reszta kafelków mozaiki: różne odcienie earth tones (brązy, zielenie, pomarańcze)
- "+ Dodaj rzecz": #5D4037 (brązowy)
- Tekst ofert: #212121 (czytelny na różnych kolorach tła kafelków)

## Typografia
- Tytuł oferty w kafełce: 14px, FontWeight.w600, 2 wiersze max
- Nazwa sprzedającego: 12px, FontWeight.normal, kolor #757575
- Cena oferty: 14px, FontWeight.bold, kolor #5D4037

## Komponenty i spacing
- Kafelki mozaiki: nieregularne wymiary (np. 2 kolumny o zmiennej szerokości)
- Padding wewnątrz kafelka: 12px
- Odstęp między kafelkami: nieregularny, 4px lub 8px zależnie od pozycji
- Główny układ: 2 kolumny mozaiki, wysokość dostosowuje się do liczby ofert
- "+ Dodaj rzecz": floating button, wysokość 56px, szerokość 56px, position: bottom right, 16px margin od krawędzi

## Kształty, głębia i motion
- Border radius: 8px dla kafelków mozaiki
- Box shadow: elevation 2 dla każdego kafelka, centralny kafełka ma cień głębszy (elevation 4) i glow effect
- Motion:
  - Animacja "wyskakiwania" kafełki 200ms przy tapping (scale 0.95→1.0, translateY -10px)
  - Efekt glow na centralnej kafełce przy najechaniu (animated glow around card)
  - Fade-in nowych kafelków przy ładowaniu (200ms)

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel pływający:
- Pozycja: bottom right, 16px margin od krawędzi prawej i dolnej
- Kolor tła: #5D4037 (brązowy)
- Kolor tekstu: Colors.white
- Shape: BorderRadius.circular(24) lub Circle (okrągły)
- Animacja: appear 300ms przy ładowaniu nowych ofert, scale 0.95→1.0 przy najechaniu

## Informacje zostawione na Home
- Mozaika kafelków z ofertami (nieregularny układ, 2 kolumny)
- Centralny kafełkaPlatformy Sprzedażowej (wykrywalny wizualnie)
- "+ Dodaj rzecz" jako floating button na dole prawo
- Brak sztywnego siatkowego układu - organiczny, "rozrzucony" wzór

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Tapping w kafełkę mozaiki → ekran ofert sprzedającego, szczegóły transakcji
- Bottom sheet z informacją "Nowość" lub "Polecane" przy kliknięcie w centralny kafełka
- Szczegóły oferty (opis, cena, kontakt) na ekranie szczegółowym

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_f.dart
lib/features/home/ui/widgets/mosaic_grid.dart (nowy widget siatki mozaikowej)
lib/features/home/ui/widgets/mosaic_category_highlight.dart (wskazanie kategorii centralnej)
```

## Układ ekranu
1. Środek: Mozaika kafelków ofert (2 kolumny, nieregularny układ, centralny kafełka wyróżniony)
2. Dół prawo: "+ Dodaj rzecz" floating button
3. Góra: Może być pokazany nagłówek "Dziecięcy Lublin" na środku lub na górze (mniejszy rozmiar, by nie zdominować mozaiki)

## Fake data
- 15-20 ofert fake jako kafełki mozaikowe
- Centralny kafełkaPlatformy Sprzedażowej (wykrywalny kolorem/brakiem)
- Reszta kafelków: różne kolory tła (earth tones), każdy z unikalnym tytułem oferty, ceną, nazwą dzielnicy
- Każdy kafełka ma zdjęcie placeholder (np. quadrate, różny kolor dla każdej oferty)
- "+ Dodaj rzecz" floating button na dole prawo

## Nawigacja
- Tapping w kafełkę mozaiki → ekran ofert sprzedającego z danymi transakcyjnymi
- Tapping w centralny kafełkaPlatformy Sprzedażowej → ekran główny ofert sprzedażowych (prioritized)
- Tapping w "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia
- Swipe w lewo na kafełce → opcje (ulubione, raport)

## Główny gest i mikrointerakcje
- Primary gesture: Tapping w kafełkę mozaiki
- Micro-interactions:
  - Animacja "wyskakiwania" 200ms (scale, translateY)
  - Efekt glow na centralnej kafełce przy najechaniu kursorem/tactile
  - Ripple effect przy tapping w kafełkę
  - Scale animation 0.95→1.0 po kliknięciu (efekt nacisku)
  - Fade-in nowych kafelków przy ładowaniu nowych ofert (200ms)
  - Shadow depth zmiana przy interakcji (karteczka "wyskakuje" z cieniem głębszym)

## Sub-ekrany lub placeholdery
- HomeVariantFScreen (preview mozaika)
- Category seller screen (po kliknięcie w kafełkę)
- Add listing screen

## Kryteria akceptacji
- [ ] Mozaika kafelków ofert widoczna na ekranie (nieregularny układ, 2 kolumny)
- [ ] Centralny kafełkaPlatformy Sprzedażowej jest wizualnie wyróżniony (inny kolor/cień)
- [ ] "+ Dodaj rzecz" floating button widoczny i dostępny (bottom right)
- [ ] Animacje "wyskakiwania" kafełek są płynne
- [ ] Efekt glow na centralnej kafełce działa przy interakcji
- [ ] Tapping w kafełkę otwiera ekran ofert sprzedającego
- [ ] Layout dostosowuje się do różnych szerokości ekranu (2 kolumny, responsywne)
- [ ] Tekst i elementy są czytelne na różnych kolorach tła kafelków
- [ ] Brak błędów flutter analyze
- [ ] Organiczny układ (nie sztywna siatka), ale still organized

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_f.dart`, klasa `HomeVariantFScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantFScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Dane mozaiki są fake i lokalne; efekt glow może używać lokalnego stanu, bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: centralny kafel Platformy Sprzedażowej z efektem glow.
- Główne CTA: floating button „+ Dodaj rzecz” w prawym dolnym rogu.
- Drugorzędne: pozostałe kafle mozaiki i nazwa aplikacji.
- Do tej samej wagi nie podbijamy: zwykłych kafli ani animacji tła.

## Anti-noise
- Nie dodajemy sztywnej, równej siatki ani długich opisów w kaflach.
- Tekst kafelka ograniczamy do tytułu (max 2 wiersze) i ceny.
- Fokus wspiera wyróżniony kafel centralny i jedno CTA.
- Różnica od pozostałych: organiczna, nieregularna mozaika zamiast listy czy zakładek.

## Anty-klon
- Różni się od pozostałych asymetrycznym układem kafelków.
- Celowo nie robi: równego gridu, carouselu ani decku kart.
- Gest, który musi działać po implementacji: tap w kafel otwierający szczegóły oferty.

## Don't make me think
- Pierwsze, co user widzi: wyróżniony centralny kafel Platformy Sprzedażowej.
- Pierwsze, co ma zrobić: tap w kafel.
- Celowo ukryte poza Home: dane sprzedającego, szczegóły transakcji, formularz dodawania.
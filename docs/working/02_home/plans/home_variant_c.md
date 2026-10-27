# Home Variant C - Swipe Category Deck

## Cel wariantu
Przewracanie kartami między kategoriami - użytkownik przewraca kartę w lewo lub w prawo, aby przejść do następnej kategorii. Platforma Sprzedażowa jako pierwsza karta, którą użytkownik widzi jako pierwszy.

## Opisowa nazwa wariantu
Swipe Category Deck

## Dlaczego pasuje do tej apki
Gest przewracania kartami jest angażujący i zabawiający, co pasuje do aplikacji dla mam - luźnego, codziennego użytkowania. Platforma Sprzedażowa jako pierwsza karta natychmiast komunikuje, że to jest główny cel aplikacji. Interakcja swipe jest naturalna dla urządzeń mobilnych.

## Archetyp
Explorer / Deck

## Gęstość
Średnia - jedna kategoria na ekran, użytkownik widzi tylko aktywną kartę. Eliminuje zmęczenie decyzyjne przez pokazywanie wszystkiego naraz.

## Pierwszy fokus wzroku
Platforma Sprzedażowa jako pierwsza karta w dekcie (po lewej stronie, łatwy dostęp thumb).

## Główne CTA
"+ Dodaj rzecz" pojawia się jako floating button na dole prawo, który jest dostępny niezależnie od tego, która karta jest aktywna. Po kliknięcie w aktywną kartę - pokazanie ofert dla tej kategorii.

## Visual direction
Animacja "przewracania karty" (flip animation 400ms), progress bar na górze pokazujący który numer karty z całkowitej liczby 10, cienie dla głębi kart.

## ThemeData notes
- Dynamiczne kolory berdasarkan aktywnej kategorii (każda karta ma swój kolor akcentowy)
- Tło: białe z delikatnym cieniem dla kart
- Animacje: płynne flip, eased curve

## Paleta kolorów
- Karta aktywna: wyróżniony kolor kategorii (różne odcienie)
- Karty nieaktywne: jaśniejsze odcienie tego samego koloru, przezroczystość 0.5
- Tło aplikacji: #FFFFFF
- "+ Dodaj rzecz": #5D4037 (brązowy)
- Progress bar: #5D4037

## Typografia
- Nagłówek na karcie: 20px, FontWeight.bold, na górze każdej karty
- Nazwa kategorii: 16px, FontWeight.w600, pod nagłówkiem
- Opis ofert: 14px, FontWeight.normal

## Komponenty i spacing
- Karta: wysokość 200px, szerokość: full screen width (z lekkim marginesem po bokach)
- Margines między kartami: 16px (przy swipe)
- Padding wewnątrz karty: 16px
- "+ Dodaj rzecz": floating button, wysokość 56px, szerokość 56px, position: bottom right, odległość 16px od krawędzi
- Progress bar: wysokość 4px, na samej górze ekranu, szerokość: 100% width

## Kształty, głębia i motion
- Border radius: 16px dla kart (okrąglone rogi, przypominające karty indeksowe)
- Box shadow: elevation 4 dla aktywnej karty, 2 dla nieaktywnych
- Motion: 
  - Flip animation 400ms przy swipe lewo/prawo (3D rotation)
  - Progress bar fill animation przy przewijaniu
  - Scale animation 0.95→1.0 przy najechaniu na przyciel

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel pływający:
- Pozycja: bottom right, 16px margin od krawędzi ekranu
- Kolor tła: #5D4037, tekst: Colors.white
- Shape: Circle (okrągły przyciel) lub przyciel z zaokrąglonymi rogami
- Animacja: appear 300ms przy zmianie karty, scale 0.95→1.0 przy najechaniu

## Informacje zostawione na Home
- Dek kart (widoczny tylko górny fragment każdej karty, lub pełna karta aktywna)
- Platforma Sprzedażowa jako pierwsza karta (lewa strona dekta)
- Progress bar na górze pokazujący numer karty z 10

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po przewróceniu karty → ekran ofert dla wybranej kategorii
- Szczegóły oferty na ekranie szczegółowym
- Bottom sheet z informacją o nowej ofercie lub polecanym przedmiocie

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_c.dart
lib/features/home/ui/widgets/category_deck.dart (nowy widget dek kart)
lib/features/home/ui/widgets/swipe_controls.dart (already exists, reuse)
lib/features/home/ui/widgets/flip_card_animation.dart (nowy widget animacji flip)
```

## Układ ekranu
1. Górna część: Progress bar pokazujący numer karty z 10
2. Środek: Dek kart - widoczna pełna karta aktywna (po lewej: Platforma Sprzedażowa), reszta kart częściowo widoczna po prawej jako "przewijane"
3. Dol prawo: "+ Dodaj rzecz" floating button
4. Dol lewe: Może być pokazany podgląd ofert lub pusty stan

## Fake data
- 10 kart kategorii, każda z unikalnym kolorem akcentowym
- Platforma Sprzedażowa jako karta numer 1 (lewa)
- Każda karta ma: tytuł kategorii, krótki opis, ikonę/lupę w prawego górnego rogu
- Przy swipe: pokazywanie fragmentu kolejnej karty po prawej stronie (preview)

## Nawigacja
- Swipe left/right - przejście do kolejnej karty kategorii
- Tapping w kartę → szczegółowy widok ofert dla tej kategorii
- Tapping w "+ Dodaj rzecz" → ekran dodawania ogłoszenia (dostępny zawsze)
- Progress bar klikalny - skok do wybranej kategorii (numer 1-10)

## Główny gest i mikrointerakcje
- Primary gesture: Swipe left/right do przewracania kart
- Micro-interactions:
  - Flip animation 400ms z eased curve (3D rotation around Y axis)
  - Progress bar update przy każdym swipe
  - Scale animation 0.95→1.0 na "+ Dodaj rzecz" przy najechaniu
  - Ripple effect przy tapping w przyciel
  - Shadow depth zmiana przy flipie karty (karta aktywna ma cień głębszy)

## Sub-ekrany lub placeholdery
- HomeVariantCScreen (preview deck)
- Category offers screen po przewróceniu karty
- Add listing screen

## Kryteria akceptacji
- [ ] 10 kart kategorii widocznych w decku (podgląd), aktywna karta pełna
- [ ] Platforma Sprzedażowa jako pierwsza karta (lewa strona)
- [ ] Swipe left/right działa płynnie z animacją flip
- [ ] Progress bar na górze aktualizuje się przy każdym swipe
- [ ] "+ Dodaj rzecz" floating button widoczny i dostępny z każdej karty
- [ ] Animacje są płynne (60fps, brak dropped frames)
- [ ] Tapping w kartę otwiera ekran ofert dla tej kategorii
- [ ] Layout dostosowuje się do różnych szerokości ekranu (orientacja landscape/portrait)
- [ ] Brak błędów flutter analyze
- [ ] Gest swipe jest intuicyjny dla użytkowników mobilnych

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_c.dart`, klasa `HomeVariantCScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantCScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Indeks aktywnej karty i animacja flip trzymane lokalnie (`StatefulWidget` + `PageController`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: aktywna karta kategorii na środku.
- Główne CTA: floating button „+ Dodaj rzecz” w prawym dolnym rogu.
- Drugorzędne: pasek postępu i podgląd kolejnej karty.
- Do tej samej wagi nie podbijamy: kart w tle ani paska postępu.

## Anti-noise
- Jedna karta naraz — bez listy i bez siatki wszystkich kategorii.
- Tekst karty ograniczony do nazwy kategorii i krótkiego opisu.
- Fokus wspiera pojedyncza karta i stały floating button.
- Różnica od pozostałych: poziomy deck kart z animacją flip.

## Anty-klon
- Różni się od pozostałych przewracaniem kart zamiast siatki, listy czy zakładek.
- Celowo nie robi: pokazywania wszystkich kategorii jednocześnie.
- Gest, który musi działać po implementacji: swipe lewo/prawo zmieniający kartę.

## Don't make me think
- Pierwsze, co user widzi: karta Platformy Sprzedażowej i postęp 1/10.
- Pierwsze, co ma zrobić: przesunąć kartę lub w nią tapnąć.
- Celowo ukryte poza Home: oferty pozostałych kart, szczegóły, formularz dodawania.
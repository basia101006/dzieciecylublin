# Home Variant A - Category Grid with Priority Tabs

## Cel wariantu
Wyświetlenie wszystkich 10 kategorii w siatce z wyróżnieniem Platformy Sprzedażowej na górze jako priorytetu. Użytkownik od razu widzi główną kategorię marketplace.

## Opisowa nazwa wariantu
Category Grid with Priority Tabs

## Dlaczego pasuje do tej apki
Platforma Sprzedażowa jest głównym use case'em aplikacji Dziecięcy Lublin. Umieszczenie jej na górze siatki kategorii natychmiast komunikuje użytkownikowi, że jest to marketplace, gdzie można coś sprzedać/oddawać/kupić. Pozwala to na szybkie nawigowanie do głównej funkcjonalności bez konieczności przeszukiwania menu.

## Archetyp
Organizer / Grid

## Gęstość
Średnia - wszystkie kategorie widoczne, ale nie przytłaczające. Siatka zapewnia porządek wizualny.

## Pierwszy fokus wzroku
Platforma Sprzedażowa (pozycja [0,0] w siatce, wyróżniona innym kolorem/obrameniem)

## Główne CTA
"+ Dodaj rzecz" - przyciel pojawia się na dole ekranu, jako ostatni element hierarchy. Po kliknięciu w kategorię Platforma Sprzedażowa - otwarcie ekranu ofert sprzedażowych.

## Visual direction
Siatka kategorie z wyróżnionym pierwszym miejscem (Platforma Sprzedażowa), animacja "wyskakiwania" ofert po kliknięciu w kategorię, cienie dla głębi.

## ThemeData notes
- Paleta: Ciepłe ziemiste kolory (#5D4037 jako primary, akcenty w kolorach kategorii)
- Typografia: Rounded sans-serif, rozmiar 16px dla etykiet kategorii
- Spacing: 8px między elementami siatki, 16px padding wokół ekranu
- Komponenty: Karty kategorii z zaokrąglonym rogami (12px), hover animation

## Paleta kolorów
- Primary: #5D4037 (brązowy - główny CTA i nagłówek)
- Secondary: #4A90E2 (niebieski - Platforma Sprzedażowa jako wyróżniona kategoria)
- Accent colors for each of 10 categories (różne odcienie z rodziny earth tones)
- Background: #FAFAFA (jasny szary)
- On Surface: #212121 (czytelny tekst)

## Typografia
- Nagłówek główny: 32px, FontWeight.bold, color: #212121
- Etykiety kategorii: 16px, FontWeight.w600, color: #5D4037
- Tekst pomocniczy: 14px, FontWeight.normal, color: #757575

## Komponenty i spacing
- Siatka kategorii: kolumna wiersze po 3-4 kafelki depend on screen width
- Padding: 16px poziomo, 24px pionowo
- Margines między kafelkami: 8px
- Kafelk kategorii: wysokość 80px, szerokość proporcjonalna do liczby kategorii
- przyciel "+ Dodaj rzecz": wysokość 56px, width: double.infinity, na dole ekranu

## Kształty, głębia i motion
- Border radius: 12px dla kafelków kategorii
- Box shadow: elevation 2 dla aktywnych kategorii, 0 dla nieaktywnych
- Motion: scale animation 1.0s przy najechaniu na kafełkę, fade-in przy pojawianiu się ofert po kliknięciu

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel:
- Kolor tła: #5D4037 (brązowy)
- Kolor tekstu: Colors.white
- FontSize: 18, FontWeight.bold
- Shape: BorderRadius.circular(24)
- Pozycja: Center dolnie, padding: EdgeInsets.all(16)
- Animacja: scale 0.95→1.0 przy najechaniu, fade-in 300ms przy pojawianiu się

## Informacje zostawione na Home
- Wszystkie 10 kategorii jako siatka (none przeniesione na sub-ekrany na tym ekranie)
- Główny nagłówek "Dziecięcy Lublin"
- Aktywność wizualna: pandy lub inne elementy brandu

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po kliknięciu w kategorię → otwarcie ekranu ofert dla wybranej kategorii
- Szczegóły oferty (zdjęcie, opis, cena, dzielnica) na ekru szczegółowym
- Kontakt kupujący-sprzedający na ekranie czatu/detalu

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_a.dart
lib/features/home/ui/widgets/category_grid.dart (nowy widget siatki)
lib/features/home/ui/widgets/category_card.dart (nowy widget pojedynczego kafelka)
```

## Układ ekranu
1. Nagłówek: "Dziecięcy Lublin" (24px padding góra)
2. Siatka kategorii: 3-4 kolumny, Platforma Sprzedażowa na pozycji [0,0] z wyróżnieniem wizualnym
3. Przyciel "+ Dodaj rzecz" na środku dołu (fixed position)

## Fake data
- 10 kategorii z nazwami: Platforma Sprzedażowa, Atrakcje, Wydarzenia, Edukacja, Sklepy Stacjonarne, Pogaduchy, Opieka Zdrowotna, Korepetycje, Zajęcia Dodatkowe, Nianie
- Każda kategoria ma mieć 3-5 przykładowych ofert (fake data: tytuł, cena, nazwa dzielnicy, zdjęcie placeholder)
- Avatar sprzedający: kreślowe twarze w kolorach kategorii

## Nawigacja
- Tapping w kategorię Platforma Sprzedażowa → rotacja ekranu ofert sprzedażowych
- Tapping w pozostałe kategorie → ekrany kategorii specyficzne (atrakcje, wydarzenia itd.)
- "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia

## Główny gest i mikrointerakcje
- Primary gesture: Tapping w kafełkę kategorii
- Micro-interactions: 
  - Scale animation 10% przy najechaniu kursorem/kontakt tactile
  - Ripple effect przy tapping w przyciel "+ Dodaj rzecz"
  - Fade-in 300ms ofert po kliknięciu w kategorię
  - Slide-up animation przy pojawianiu się przyciela na dole

## Sub-ekrany lub placeholdery
- HomeVariantAScreen (preview shell)
- Home offers screen po kliknięciu w kategorię (placeholder z listą ofert)
- Add listing screen (placeholder z formularzem)

## Kryteria akceptacji
- [ ] Wszystkie 10 kategorii widocznych na ekranie jednocześnie
- [ ] Platforma Sprzedażowa wyróżniona wizualnie (inny kolor/obramowanie)
- [ ] Siatka dostosowuje się do szerokości ekranu (responsive)
- [ ] Tapping w kategorię otwiera odpowiedni ekran ofert
- [ ] "+ Dodaj rzecz" pojawia się na dole ekranu, działa płynnie
- [ ] Animacje są płynne (60fps)
- [ ] Tekst i elementy są czytelne na różnych rozdzielczościach
- [ ] Brak żadnych błędów flutter analyze

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_a.dart`, klasa `HomeVariantAScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantAScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Brak Cubitów, Repository i backendu; dane fake i stan lokalny w pliku wariantu.

## Hierarchy contract
- Najważniejsze wizualnie: kafel Platformy Sprzedażowej na pozycji [0,0], wyróżniony kolorem #4A90E2.
- Główne CTA: pill „+ Dodaj rzecz” na dole ekranu, pełna szerokość, kolor #5D4037.
- Drugorzędne: pozostałe 9 kafli kategorii oraz nagłówek „Dziecięcy Lublin”.
- Do tej samej wagi nie podbijamy: nagłówka, pozostałych kafli ani animacji tła.

## Anti-noise
- Nie dodajemy filtrów, sortowania ani paska wyszukiwania tylko po to, by ekran wyglądał bogato.
- Tekst ograniczamy do krótkich etykiet kategorii (1–2 słowa).
- Fokus wspiera jeden wyróżniony kafel i jedno CTA na dole.
- Różnica od pozostałych: wszystkie kategorie widoczne naraz w siatce, bez przewijania kart.

## Anty-klon
- Różni się od pozostałych pełną siatką kategorii zamiast decku, listy czy carouselu.
- Celowo nie robi: swipe'u między kategoriami, wyszukiwarki i filtrów na Home.
- Gest, który musi działać po implementacji: tap w kafel kategorii otwierający jej oferty.

## Don't make me think
- Pierwsze, co user widzi: wyróżniony kafel Platformy Sprzedażowej.
- Pierwsze, co ma zrobić: tap w kategorię.
- Celowo ukryte poza Home: filtry, szczegóły ofert, formularz dodawania.
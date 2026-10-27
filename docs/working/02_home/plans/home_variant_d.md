# Home Variant D - CTA Priority with Quick Tabs

## Cel wariantu
Główny nacisk na główny CTA ("+ Dodaj rzecz") jako pierwszy element, który użytkownik widzi. Kategorie dostępne jako szybkie menu na górze lub bocznym pasku, ale nie dominują na ekranie. Platforma Sprzedażowa jako główna kategoria w szybkim dostępie.

## Opisowa nazwa wariantu
CTA Priority with Quick Tabs

## Dlaczego pasuje do tej apki
Dla wielu użytkowników główną przyczyną otwarcia aplikacji jest dodanie nowej rzeczy do sprzedaży lub oddania. Umieszczenie "+ Dodaj rzecz" jako pierwszego elementu natychmiast komunikuje, co można zrobić w aplikacji. Kategorie dostępne jako szybkie zakładki, ale nie rywalizują o uwagę z głównym celem.

## Archetyp
Action-oriented / Primary

## Gęstość
Niska - CTA jako centralny element ekranu, reszta elementów (kategorie) jako wsparcie. Użytkownik nie jest przytłoczony wyborem na start.

## Pierwszy fokus wzroku
Główny przyciel "+ Dodaj rzecz" wyświetlany na środku ekranu od razu po załadowaniu Home.

## Główne CTA
"+ Dodaj rzecz" - duży przyciel, kontrastowy kolor, animacja najechania. Po kliknięciu → ekran dodawania nowego ogłoszenia z wyborem kategorii jako kolejnego kroku.

## Visual direction
Główny CTA przyciąga wzrok za pomocą kontrastu kolorystycznego. Szybkie menu kategorii pojawia się jako overlay lub bottom sheet po najechaniu lub tapping w małą ikonę obok CTA. Animacja najechania (hover state) dla CTA.

## ThemeData notes
- Jeden dominantny kolor CTA (#5D4037), reszta motywu stonowana
- Cały ekran poza CTA w kolorze białym (#FFFFFF) lub bardzo jasnym szarym
- Akcentowe kolory kategorii pojawiają się dopiero po interakcji z CTA

## Paleta kolorów
- Primary CTA: #5D4037 (brązowy - dominujący na ekranie)
- Tło ekranu: #FFFFFF lub #FAFAFA
- Tekst główny: #212121
- Szybkie menu kategorii: pojawia się w kolorach accent po interakcji (np. po najechaniu na CTA)
- Ikony kategorii: #757575 (neutralne) do momentu interakcji

## Typografia
- Główny nagłówek "Dziecięcy Lublin": 24px, FontWeight.bold, góra ekranu lub nad CTA
- "+ Dodaj rzecz": 18px, FontWeight.bold, na przycielu
- Tekst pomocniczy: 14px, FontWeight.normal

## Komponenty i spacing
- Główny CTA: wysokość 60px, width: double.infinity, positioned center górnie lub center ekranu
- Padding: 24px pionowo od góry ekranu do CTA, 16px poziomo
- Szybkie menu kategorii: pojawia się jako przyciel "i" obok CTA lub tap w małą ikonę, opcjonalnie bottom sheet z kategoriami
- Spacing między CTA a treścią beneath: 16px

## Kształty, głębia i motion
- Border radius: 30px dla głównego CTA ( Bardzo okrągły, przyciągający uwagę)
- Box shadow: elevation 8 dla CTA (bardzo wyraźny shadow, przyciągający wzrok)
- Motion: 
  - CTA hover state: scale 1.0→1.05, shadow rozszerzenie
  - Pojawienie się szybkiego menu: slide-down 200ms
  - Fade-out szybkiego menu po kliknięciu w przyciel CTA

## Treatment głównego CTA
"+ Dodaj rzecz" przyciel:
- Kolor tła: #5D4037 (brązowy, dominujący)
- Kolor tekstu: Colors.white
- FontSize: 18, FontWeight.bold
- Shape: BorderRadius.circular(30) (bardzo zaokrąglony, "pill" kształt ale ekstremalny)
- Pozycja: Center górnie ekranu (lub center środkowy zależnie od wariantu)
- Animacja: scale 1.0→1.05 przy najechaniu, shadow rozszerzenie z 8dp do 12dp

## Informacje zostawione na Home
- Główne CTA "+ Dodaj rzecz" jako pierwszy element wizualny
- Nazwa aplikacji "Dziecięcy Lublin" na górze (mniejsza niż CTA, ale obecna)
- Brak rozproszonych kategorii na ekranie na start - skupienie na jednym celu

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po kliknięciu w "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia z wyborem kategorii jako krokiem 1
- Szybkie menu kategorii jako bottom sheet po najechaniu na małą ikonę "i" obok CTA
- Po wyborze kategorii → ekran z ofertami dla wybranej kategorii

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_d.dart
lib/features/home/ui/widgets/cta_priority_button.dart (nowy widget priorytetowy CTA)
lib/features/home/ui/widgets/quick_category_menu.dart (opcjonalny, bottom sheet / overlay)
```

## Układ ekranu
1. Górny środek: Główne CTA "+ Dodaj rzecz" (ogromny, kontrastowy)
2. Nad CTA lub pod: Nagłówek "Dziecięcy Lublin" (mniejszy, tło równoległe)
3. Pod CTA: Opcjonalnie szybkie menu kategorii (ikony małe, pojawia się po interakcji)
4. Reszta ekranu: czysty przestrzeń, brak chaosu wizualnego

## Fake data
- Główny CTA: "+ Dodaj rzecz" (stały tekst)
- Nagłówek: "Dziecięcy Lublin" (stały tekst)
- Szybkie menu kategorii: 10 ikon kategorii w miniaturze, pojawiające się po interakcji z CTA (placeholdery)

## Nawigacja
- Tapping w "+ Dodaj rzecz" → ekran dodawania nowego ogłoszenia (pierwszy krok: wybór kategorii)
- Tapping w szybkie menu kategorii → wybór kategorii, dalszy przepływ do ofert
- Po wyborze kategorii → ekran ofert dla wybranej kategorii

## Główny gest i mikrointerakcje
- Primary gesture: Tapping w "+ Dodaj rzecz"
- Micro-interactions:
  - CTA hover state: scale 1.0→1.05, shadow rozszerzenie (ease curve)
  - Ripple effect przy tapping w CTA
  - Pojawienie się szybkiego menu: slide-down 200ms z eased curve
  - Fade-out szybkiego menu po kliknięciu w kategorię lub CTA
  - Animacja fade-out ekranu głównego przy nawigacji do ekranu dodawania

## Sub-ekrany lub placeholdery
- HomeVariantDScreen (preview z głównym CTA)
- Add listing screen (wybór kategorii jako krok pierwszy)
- Category offers screen (po wyborze kategorii)

## Kryteria akceptacji
- [ ] Główne CTA "+ Dodaj rzecz" widoczne od razu po załadowaniu Home
- [ ] CTA ma kontrastowy kolor (#5D4037 na białym tle)
- [ ] Border radius jest ekstremalny (30px+) przyciągający uwagę
- [ ] Shadow CTA jest wyraźny (elevation 8)
- [ ] Szybkie menu kategorii pojawia się po interakcji z CTA (najechanie lub tapping)
- [ ] Tapping w CTA otwiera ekran dodawania ogłoszenia
- [ ] Animacje hover i pojawianie się menu są płynne
- [ ] Tekst jest czytelny na różnych rozdzielczościach
- [ ] Brak błędów flutter analyze
- [ ] Żadnych kategorii wizualnych na ekranie startowym (opcjonalnie jako ikony obok CTA)

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_d.dart`, klasa `HomeVariantDScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantDScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Stan otwartego szybkiego menu trzymany lokalnie (`StatefulWidget` + `setState`), bez Cubitów.

## Hierarchy contract
- Najważniejsze wizualnie: duże CTA „+ Dodaj rzecz” na środku ekranu.
- Główne CTA: dominujący pill w kolorze #5D4037 z cieniem elevation 8.
- Drugorzędne: nazwa aplikacji oraz ukryte szybkie menu kategorii.
- Do tej samej wagi nie podbijamy: ikon kategorii ani nagłówka.

## Anti-noise
- Na start nie pokazujemy siatki kategorii ani listy ofert — tylko jedno CTA.
- Nie dodajemy tekstów marketingowych ani wielu akcji o równej wadze.
- Fokus wspiera kontrast i rozmiar jednego przycisku.
- Różnica od pozostałych: ekran zbudowany wokół jednej akcji, nie wokół przeglądania.

## Anty-klon
- Różni się od pozostałych prymatem CTA nad przeglądaniem kategorii.
- Celowo nie robi: pokazywania ofert przed podjęciem akcji.
- Gest, który musi działać po implementacji: tap w CTA otwierający dodawanie ogłoszenia.

## Don't make me think
- Pierwsze, co user widzi: „+ Dodaj rzecz”.
- Pierwsze, co ma zrobić: tap w CTA.
- Celowo ukryte poza Home: kategorie w bottom sheetcie, oferty, filtry.
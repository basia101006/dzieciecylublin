# Home Variant C - Quick Add Flow

## Cel wariantu
Eliminować barierę wejścia do aplikacji poprzez pokazanie użytkownikowi od razu przycisku "+" i przewodnika krok po kroku do dodania pierwszej oferty. Główna wartość to realizacja głównej korzyści apki: "dodaj ogłoszenie w 2 minuty".

## Opisowa nazwa wariantu
Quick Add Flow

## Dlaczego pasuje do tej apki
Główna funkcja apki to dodawanie ogłoszeń "w 2 minuty". Ten wariant kładzie nacisk na szybkie tworzenie treści - użytkownik nie musi najpierw przeglądać ofert, od razu idzie do działania.

## Archetyp
Creator / Publisher

## Gęstość
Bardzo niska - przewodnik krok po kroku, minimalne elementy na ekranie

## Pierwszy fokus wzroku
Przycisk "+" na środcu dołu ekranu

## Visual direction
Prosty, skupiony, bez rozpraszaczy

## ThemeData notes
Minimalistyczny, jedno kolorowe CTA, dużo białej przestrzeni, "empty state" jako instrukcja

## Paleta kolorów
- Tło główne: czyste białe #FFFFFF
- Akcent CTA: intensywny niebieski #1976D2
- Tekst primary: ciemny brązowy #333333
- Sekcja guidance: szary #777777

## Typografia
- Główny tytuł: Inter Bold 24px (center ekranu)
- Instrukcja krok po kroku: Inter Regular 14px
- Przycisk "Rozpocznij": Inter Medium 16px

## Komponenty i spacing
- Przycisk "+": 88x88 dp, centralnie na dole, z animacją najechania
- Pasek przewodnika: height 48 dp z ikoną i tekstem
- Padding ekranu: 16px po bokach treści

## Kształty, głębię i motion
- Kształt przycisku "+": idealny kołowy z cieniem elevation 4
- Motion: pulsowanie przycisku (+3% skala co 3s) przy cierpłej aplikacji
- Animate nowego użytkownika: scale entrance 300ms

## Treatment głównego CTA
Główny CTA to gigantyczny przycisk "+" na środku dołu. Etykieta: "Dodaj ogłoszenie w 2 minuty". Po tapie: przewód krok po kroku (3 ekrany).

## Informacje zostawione na Home
- Gigantyczny przycisk "+" na środcu dołu
- Krótki opis: "Dodaj ogłoszenie w 2 minuty"
- Ikona pandy jako elemento wzrokowe

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny formularz dodawania oferty (krok 1: zdjęcie, krok 2: opis, krok 3: kategoria i dzielnica)
- Ekrany podglądu każdego kroku
- Ekranu podsumowania przed opublikowaniem

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_c.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_c_step_indicator.dart` - indicator kroków
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z body Centered
- Gigantyczny przycisk "+" na środcu dołu (principalny fokus)
- Napis "Dodaj ogłoszenie w 2 minuty" nad przyciskiem
- Brak aplikbaru (prosty ekran fokusu na dodawaniu)
- Brak listy ofert (nie ma na tym ekranie)

## Fake data
- Tekst przewodnika: "Krok 1: Dodaj zdjęcie", "Krok 2: Opisz przedmiot", "Krok 3: Wybierz kategorię i dzielnicę"
- Placeholder zdjęcia: ikona pandy z napisem "ZDJĘCIE"
- Tytuł miejsca: "Wybierz kategorię"

## Nawigacja
- Tap w "+": uruchomienie przewodu krok po kroku (stepper)
- Swipe w lewo/prawo między krokami formularza
- Back button/cancel: powrót do poprzedniego kroku lub zamknięcie
- Po ukończeniu: powrót na Home z komunikatem sukcesu

## Główny gest i mikrointerakcje
- Tap w "+": powiększenie przycisku do 110% i start animacji przewodnika
- Drag między krokami formularza ( swipe between steps )
- Mikrointerakcja: pulsowanie przycisku "+" gdy aplikacja działa w tle
- Feedback haptics przy przejściu między krokami (short vibration)

## Sub-ekrany lub placeholdery
- HomeVariantCScreenWelcome - ekran powitalny z przyciskiem "+"
- HomeVariantCStepper1Placeholder - placeholder pierwszego kroku (zdjęcie)
- HomeVariantCStepper2Placeholder - placeholder drugiego kroku (opis)
- HomeVariantCStepper3Placeholder - placeholder trzeciego kroku (kategoria/dzielnica)
- HomeVariantCSuccessScreen - ekran sukcesu po opublikowaniu

## Sposób podpięcia do preview
- Wariant C jest aktywowany przy wybierciu "Quick Add Flow" ze switchera wariantów
- Przełączanie między wariantami przez HomeVariantSwitcher
- Stepper zadeklarowany jako stan wirtualny w HomeVariantC, nie pobiera z backendu

## Kryteria akceptacji
- [ ] Gigantyczny przycisk "+" widoczny na środcu dołu
- [ ] Etykieta "Dodaj ogłoszenie w 2 minuty" widoczna nad przyciskiem
- [ ] Tap w "+" uruchamia przewód krok po kroku
- [ ] Możliwość przewijania między krokami formularza (swipe)
- [ ] Animasja powiększenia przy tocarce przycisku
- [ ] Haptics przy przejściu między krokami
- [ ] Po ukończeniu: komunikat sukcesu i powrót na Home
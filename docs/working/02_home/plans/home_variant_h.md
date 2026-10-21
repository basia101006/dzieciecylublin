# home_variant_h.md

## Cel
Floating Action Button w centrum + kategorie rozproszone wokół + pandas w rogach jako maskotka aplikacji. Główny impuls to FAB, a kategorie dostępne po długim naciśnięciu lub po tapie w FAB rozszerzający się do siatki.

## Opisowa nazwa wariantu
Floating Action + Categories

## Dlaczego pasuje do tej apki
FAB (Floating Action Button) jako główny impuls do dodawania rzeczy, a kategorie rozproszone wokół pozwalają na szybki podgląd dostępnych kategorii bez konieczności wychodzenia z ekranu głównego. Pandas w rogach budują emocjonalny związek i rozpoznawalność marki.

## Archetyp
Action / Initiation

## Gęstość
Średnia – FAB w centrum, kategorie wokół, pandas w rogach

## Pierwszy fokus wzroku
Środek ekranu – FAB

## Visual direction
FAB z ikoną "+", kategorie rozproszone wokół w łuku, pandas w rogach ekranu, animacja rozszerzania FAB do siatki kategorii

## ThemeData notes
FAB z kontrastowym kolorem, kategorie w pastelach, pandas w tych samych kolorach co w innych wariantach, spójna typografia przez cały ekran

## Paleta kolorów
- FAB: zielony "#4CAF50" lub pomarańczowy "#FF5722"
- Kategorie: pastelowe odcienie niebieskiego, różu, zieleni, pomarańczu
- Pandas: niebieski (#4A90E2) i różowy (#FFB6C1)
- Tło: białe (#FFFFFF) lub bardzo jasne szare (#FAFAFA)

## Typografia
- Tekst FAB: "Dodaj rzecz", wag 600
- Tekst kategorii: wag 400, mniejszy niż FAB
- Reszta tekstu: wag 400

## Komponenty i spacing
- FAB: min 56x56dp, colocado na środku ekranu
- Kategorie: rozproszone wokół FAB w odległości 80px, rozmiar kołowy 40x40dp
- Pandas w rogu: promień 24px, oddalone od rogu o 32px, elevated 2dp

## Kształty, głębią i motion
- Animacja FAB rozszerzającego się do siatki kategorii: 200ms, eased curve
- Kategorie po rozszerzeniu FAB: pojawiają się stopniowo po 100ms każdy
- Pandas w rogu: mruganie co 4s
- Powiększenie FAB przyciśnięcia: 0.95x przez 0.1s, powrót do 1.0x

## Treatment głównego CTA
Główny CTA to FAB – główny przyciel rozszerzający się do siatki kategorii po tapie. Po rozszerzeniu FAB disappeara i zamienia się w siatkę kategorii, a pod spodem pojawia się przyciel "+ Dodaj ofertę" na dole center.

## Hierarchy contract
1. Jeden dominujący fokus: FAB centralny
2. Drugi poziom: kategorie rozproszone wokół FAB, pandas w rogu ekranu
3. Trzeci poziom: przyciel "+ Dodaj ofertę" na dole center po rozszerzeniu FAB
4. Czego styl nie może podbić do tej samej wagi: żadnych elementów rywalizujących o uwagę z FAB na etapie początkowym, żadnych długich opisów na ekranie początkowym, żadnych chmur kategorii wieżących nad FAB

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- FAB centralny z ikoną "+"
- Kategorie rozproszone wokół (po tapie w FAB)
- Pandas w rogu ekranu jako maskotka
- Po rozszerzeniu FAB: przyciel "+ Dodaj ofertę" na dole center

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny ekran wyboru: "Co robisz dzisiaj?" z opcjami: Dodaj rzecz, Przeglądaj, Moje rzeczy
- Bottom sheet z listą ostatnio dodawanych rzeczy

## Struktura plików
- `lib/features/home/ui/widgets/fab_button.dart` – główny widget przyciela FAB
- `lib/features/home/ui/widgets/category_expander.dart` – kategorie rozszerzające się z FAB
- `lib/features/home/widgets/panda_corner.dart` – panda w rogu ekranu
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Środek ekranu: FAB z ikoną "+"
- Wokół FAB: kategorie rozproszone wokół w łuku (po tapie w FAB)
- Dolne rogi ekranu: pandas jako maskotka aplikacji
- Po rozszerzeniu FAB: przyciel "+ Dodaj ofertę" na dole center

## Fake data
- Jeden FAB: "+ Dodaj rzecz" z ikoną plusa
- Kategorie po rozszerzeniu FAB: 10 kategorii wokół (Platforma Sprzedażowa, Opieka zdrowotna, Nianie, Atrakcje, Zajęcia dodatkowe, Sklepy stacjonarne, Korepetycje, Pogaduchy, Wydarzenia, Edukacja)
- Pandas w rogu: niebieski i różowy, imiona "Basia" i "Zosia"

## Nawigacja
- Tap w FAB → rozszerzanie do siatki kategorii (animacja 200ms)
- Długie naciśnięcie na FAB → bezpośrednie otwarcie bottom sheet z ofertami
- Tap w kategorię po rozszerzeniu FAB → nawigacja do ekranu kategorii
- Tap w pandas w rogu → pokaż bottom sheet z ofertami

## Gesty i mikrointerakcje
- Tap w FAB → rozszerzanie do siatki kategorii (animacja 200ms)
- Długie naciśnięcie na FAB → bezpośrednie otwarcie bottom sheet
- Tap w kategorię po rozszerzeniu FAB → nawigacja do ekranu kategorii
- Tap w pandas w rogu → pokaż bottom sheet z ofertami
- Hover state (mobile: press) na FAB: subtelne powiększenie 1.05x

## Sposób podpięcia do preview
HomePreviewShell pokazuje FAB centralny + kategorie po tapie + pandas w rogu do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] FAB centralny jest widoczny i ma min. 56x56dp
- [ ] po tapie w FAB kategorie rozszerzają się wokół (animacja 200ms)
- [ ] Długie naciśnięcie na FAB otwiera bottom sheet bezpośrednio
- [ ] pandas w rogu ekranu są widoczne i rozpoznawalne
- [ ] Design wygląda równo w orientacjach portrait i landscape
- [ ] animacja rozszerzania FAB jest płynna (60fps)
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
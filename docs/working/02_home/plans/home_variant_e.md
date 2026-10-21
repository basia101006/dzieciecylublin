# home_variant_e.md

## Cel
Timeline of categories with pandas as milestones – użytkownik widzi postęp przez kategorię, a pandas pojawiają się jako mile stones w drodze do celu.

## Opisowa nazwa wariantu
Timeline with Categories

## Dlaczego pasuje do tej apki
Użytkownicy lubią widzieć postęp – "ile już zrobiłem, ile zostało". Timeline pokazuje jasną ścieżkę – od dodania pierwszej oferty do osiągnięcia celu, co motywuje do działania. Pandas pojawiają się jako mile stones (np. przy 25%, 50%, 75% postępu), budując emocjonalny związek.

## Archetyp
Postęp / Droga

## Gęstość
Średnia – pionowy timeline z kategoriami poziomo u góry, pandas pojawiają się jako mile stones w trakcie scrollu

## Pierwszy fokus wzroku
Lewa góra – data dodania pierwszej oferty lub punkt startowy timeline'u

## Visual direction
Pionowy timeline z kategoriami poziomo u góry, pandas pojawiają się jako mile stones w trakcie scrollu, linia łącząca milestones

## ThemeData notes
Czyszysta struktura timeline, wyraźne separator, pandas jako mile stones w innym kolorze niż chmury kategorii

## Paleta kolorów
- Tło główne: białe (#FFFFFF)
- Tło timeline: jasnoszare (#F5F5F5)
- Kategoria u góry: różne kolory dla każdej z 10 kategorii (patrz wariant B)
- Pandas milestones: niebieski (#4A90E2) i różowy (#FFB6C1)
- Tekst oferty: ciemny szary (#5F6368)

## Typografia
- Tytuł timeline: Headline Medium, wag 600
- Data etapu: Body Small, wag 400
- Opis etapu: Caption, wag 400

## Komponenty i spacing
- Linia timeline: wysokość 4px ciągła linia
- Punkty milestones: koła diameter 8px z 16px odstępami poziomo
- Odstęp poziomy między punktami: 40px (adaptacyjne)
- Odstęp pionowe: 24px między grupami etapów
- Pandas milestones: pojawiają się koło wpisu co 3 oferty

## Kształty, głębią i motion
- Kąty okrągłych markerów: 50%
- Animacja pojawiania się milestones: 300ms fade-in delay po 100ms każdy kolejny
- Pulse effect na milestone: 2s loop, subtelne
- Pandas pojawiające się jako mile stones: delikatne "wybijanie się" z linii

## Treatment głównego CTA
Główny CTA to "+ Dodaj rzecz" na dole timeline'a, który prowadzi do akcji dodawania rzeczy, ale nie jest głównym fokusem wizualnym – fokus jest na timeline i milestones z pandas.

## Hierarchy contract
1. Jeden dominujący fokus: timeline postępu z kategoriami u góry
2. Drugorzędne: pandas milestones pojawiające się w trakcie scrollu, CTA na dole
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego poza timeline, długiego tekstu, elementów rywalizujących o uwagę użytkownika poza timeline'm

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Linia timeline z kategoriami u góry
- Pandas milestones pojawiające się co 3 oferty
- Licznik "X dni do osiągnięcia celu" lub "Pozostało kroków"

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis każdego etapu timeline'a
- Szczegóły odbioru i daty
- Lista rzeczy związanych z tym timeline'em

## Struktura plików
- `lib/features/home/ui/widgets/timeline_widget.dart` – główny widget timeline'a
- `lib/features/home/widgets/timeline_milestone.dart` – pojedynczy punkt milestones
- `lib/features/home/widgets/panda_milestone_marker.dart` – marker pandas jako mile stones
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/ui/bottom_sheets/offer_bottom_sheet.dart` – bottom sheet z ofertą

## Układ ekranu
- Górny pasek: kategorie u góry (przesuwne chmury lub lista)
- Środek: pionowy timeline z linią i markerami
- Dolny pasek: przyciel "+ Dodaj rzecz" na dole timeline'a

## Fake data
- 4 przykładowe etapy timeline'u: "Znaleziono ofertę", "Zatwierdzono wymianę", "Umówiono się", "Odbiór completed"
- Każdy etap z unikalną ikoną i krótkim opisem daty
- Pandas milestones pojawiają się przy etapie 2 i 4 (po 25% i 75% postępu)

## Nawigacja
- Tap w milestone → ekspansja do szczegółów
- Swipe w lewo/w prawo: nawigacja między etapami (opcjonalnie)
- CTA na dole: przejście do ekranu dodawania rzeczy

## Gesty i mikrointerakcje
- Tap w milestone → ekspansja do szczegółów
- Long press: opcjonalne menu akcji
- Animacja fade-in kolejnych etapów przy scrollu

## Sposób podpięcia do preview
HomePreviewShell pokazuje timeline z kategoriami i pandas milestones do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] Timeline linia jest widoczna od lewej do prawej (portrait) lub góry do dołu (landscape)
- [ ] Milestone marker'y są klikalne i pokazują szczegóły
- [ ] Pandas milestones pojawiają się co 3 oferty
- [ ] Aktywny milestone ma wyraźne wyróżnienie wizualne
- [ ] Przyciel na dole działa poprawnie
- [ ] Timeline adaptuje się do orientacji ekranu
- [ ] faktyczne dane timeline'u odpowiadają strukturze IDEA.md
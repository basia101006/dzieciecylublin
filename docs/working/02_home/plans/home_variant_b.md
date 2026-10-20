# home_variant_b.md

## Cel
Przedstawienie rzeczy poprzez timeline postępu - użytkownik widzi kolejność wydarzeń i postęp w zdobyciu rzeczy, od czego zaczynają i gdzie są w drodze.

## Opisowa nazwa wariantu
Timeline postępu

## Dlaczego pasuje do tej apki
Użytkownicy cenią przejrzystość i rozumienie "droga jaką muszą przejść". Timeline pokazuje jasny ścieżkę postępu - od znalezienia rzeczy po jej odbiór, co motywuje do działania.

## Archetyp
Postęp / Droga

## Gęstość
Średnia - compact timeline layout z kluczowymi mijankami

## Pierwszy fokus wzroku
Lewy górny róg - data rozpoczęcia lub najważniejszy punkt timeline'u

## Visual direction
Linia czasowa z oznaczeniami milestones, ikonami etapów, przewijanie pionowe

## ThemeData notes
Spojrzysta paleta, wyraźna separacja etapów linią, spójna typografia dat i opisów

## Paleta kolorów
- Tło główne: białe (#FFFFFF)
- Tło timeline: jasnoszare (#F5F5F5)
- Akcent etapu: niebieski (#4A90E2)
- Tekst dat: ciemny szary (#4A4A4A)
- Tekst opisów: średni szary (#5F6368)

## Typografia
- Tytuł timeline: Headline Medium, wag 600
- Data etapu: Body Small, wag 400
- Opis etapu: Caption, wag 400

## Komponenty i spacing
- Timeline line height: 4px ciągła linia
-punkty milestones: koła diameter 8px z 16px odstępami
- Espacing poziome między punktami: 40px (adaptacyjne)
- Espacing pionowe: 24px między grupami etapów

## Kształty, głębią i motion
- Kąty okrągłych markerów: 50%
- Animacja pojawianiu się etapu: 300ms fade-in delay po 100ms każdy kolejny
- Pulse effect na aktywny etap: 2s loop, subtelne

## Treatment głównego CTA
Główny CTA to przycisk "Dołącz do rozegranej" lub "Pokaż mi kolejny etap" na dole timeline'a, który prowadzi do akcji dodawania rzeczy.

## Informacje zostawione na Home
- Tytuł timeline'a "Mój postęp w recebiu rzeczy"
- Ikona etapu u dołu timeline'a (np. cel goal icon)
- Licznik "X dni do odbioru" lub "Pozostało kroków"

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis każdego etapu timeline'a
- Szczegóły odbioru i daty
- Lista rzeczy związanych z tym timeline'em

## Struktura plików
- `lib/features/home/ui/widgets/timeline_widget.dart` - główny widget timeline'a
- `lib/features/home/ui/widgets/timeline_milestone.dart` - pojedynczy punkt milestones
- `lib/features/home/models/timeline_model.dart` - model punktów timeline'u

## Układ ekranu
- Górny pasek z tytułem i przyciskiem nawigacyjnym
- Środek: pionowy timeline z linią i markerami
- Dolny pasek z głównym CTA przyciskiem

## Fake data
- 4 przykładowe etapy timeline'u: "Znaleziono rzecz", "Zatwierdzono wymianę", "Umówiono się", "Odbiór completed"
- Każdy etap z unikalną ikoną i krótkim opisem daty

## Nawigacja
- Tap w milestone: otwórz bottom sheet z szczegółami etapu
- Swipe w lewo/wo prawo: nawigacja między etapami (opcjonalnie)
- CTA na dole: przejście do ekranu dodawania rzeczy

## Gesty i mikrointerakcje
- Tap w milestone: ekspansja do szczegółów
- Long press: opcjonalne menu akcji
- Animacja fade-in kolejnych etapów przy scrollu

## Sposób podpięcia do preview
HomePreviewShell pokazuje timeline z 4 przykładowymi etapami do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] Timeline linia jest widoczna od lewej do prawej (portrait) lub góry do dołu (landscape)
- [ ] Milestone marker'y są klikalne i pokazują szczegóły
- [ ] Aktywny etap ma wyraźne wyróżnienie wizualne
- [ ] Przejście do dolnego CTA działa poprawnie
- [ ] Timeline adaptuje się do orientacji ekranu
- [ ] Faktyczne dane timeline'u odpowiadają strukturze IDEA.md
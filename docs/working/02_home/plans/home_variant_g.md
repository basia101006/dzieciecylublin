# Home Variant G - Search Focus

## Cel wariantu
Pokazać użytkownikowi duży pasek wyszukiwania na samej górze ekranu z przykładowymi frazami, pozwalającym na szybkie znalezienie czegoś konkretnego. Główna wartość to bezpośredniość - "znajdź to, czego szukasz".

## Opisowa nazwa wariantu
Search Focus

## Dlaczego pasuje do tej apki
Użytkownik wie czego szuka - wpisz frazę i szybko znajdź. Ten wariant kładzie nacisk na wyszukiwanie jako główny punkt wejścia na Home, bez rozpraszaczy na początku.

## Archetyp
Searcher / Intended Finder

## Gęstość
Średnia - duży pasek wyszukiwania + przykładowe sugestie pod nim

## Pierwszy fokus wzroku
Pasek wyszukiwania na samej górze ekranu z przykładowymi frazami

## Visual direction
Funkcjonalny, bezpośredni

## ThemeData notes
Pasek wyszukiwania z ikoną lupy, kontrastowy tło, czytelna czcionka, przykładowe frazy w szarym tekście jako placeholder

## Paleta kolorów
- Tło główne: białe #FFFFFF
- Pasek wyszukiwania: przezroczysty lub jasny szary #F5F5F5
- Ikona lupy: niebieska #2196F3
- Tekst w pasku: ciemny szary #777777 (placeholder), czarny przy wpisywaniu
- Tło klawiatury: białe

## Typografia
- Placeholder w pasku: Inter Regular 14px (np. "Czego szukasz?")
- Tytuł ekranu: Inter SemiBold 18px nad paskiem
- Tekst wyników: Inter Medium 14px

## Komponenty i spacing
- Pasek wyszukiwania: height 48dp, pełna szerokości ekranu, padding horizontal 16px
- Ikona lupy: lewy element paska, wielkość 24dp
- Przykładowe frazy: height 24dp każda, padding vertical 4px, horizontal 8px

## Kształty, głębię i motion
- Kształt paska wyszukiwania: border radius 24px (okrągłe, wyraźne)
- Motion: fade-in przykładowych fraz przy pojawianiu się ekranu, scale input 1.0->1.05 przy najechaniu
- Animation keyboard: slide-up 250ms, fade-out przykładów 200ms

## Treatment głównego CTA
"Znajdź to, czego szukasz" jako placeholder w pasku wyszukiwania. Po wyszukaniu: przekierowanie do listy ofert z wynikami. CTA primary to wyszukiwanie.

## Informacje zostawione na Home
- Pasek wyszukiwania na samej górze z ikoną lupy i placeholderem "Czego szukasz?"
- 3-5 przykładowych fraz pod paskiem (np. "buciki", "zabawka", "wózek")
- Brak listy ofert na ekranie głównym (po wyszukaniu użytkownik trafia do listy)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Wyniki wyszukiwania jako oddzielny ekran z listą ofert
- Możliwość filtrowania wyników po kategorii lub dzielnicy w innej warstwie
- Historia ostatnich wyszukiwań w panelie bocznym

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_g.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_search_bar.dart` - pasek wyszukiwania
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z AppBar z tytułem "Dziecięcy Lublin" (opcjonalnie)
- Body: główny element to pasek wyszukiwania na samej górze + przykładowe frazy poniżej
- Brak FAB (akcja wyszukiwania prowadzi do innego ekranu)
- Puste miejsce poniżej paska (aż do momentu wyszukania)

## Fake data
- Placeholder w pasku: "Czego szukasz?"
- Przykładowe frazy: "Czyste buciki", "Zabawka edukacyjna", "Wózek spacerowy", "Deska do krojenia"
- Tekst przykładów: szary, lekko przezroczysty jako hint

## Nawigacja
- Tap w pasek wyszukiwania: otwarcie klawiatury i focus na pole wyszukiwania
- Wyświetlenie przykładowych fraz pod paskiem jako sugerowane szybkie wyszukiwania
- Tekst wpisany w pasku: przekierowanie do listy ofert z wynikami
- Klawisz "Anuluj" / "Gotowe": zamknięcie klawiatury i powrót do Home
- Back button: powrót do poprzedniego ekranu lub Home

## Główny gest i mikrointerakcje
- Tap w pasek wyszukiwania: focus klawiatury i animacja przykładów (fade out 200ms)
- Mikrointerakcja: ikona lupy lekko świeci (puls 2s) przy focusie paska
- Animation: pole wyszukiwania rozszerza się przy focusie (szerokość z 200dp do pełna), 250ms
- Przy najechaniu na przykładową frazę: mała animacja selection (scale 1.0->1.05)

## Sub-ekrany lub placeholdery
- HomeVariantGSearchBarPlaceholder - placeholder pasek wyszukiwania z przykładmi fraz
- HomeVariantGResultsListPlaceholder - placeholder listy wyników wyszukiwania
- HomeVariantGDetailScreen - ek szczegółów oferty
- HomeVariantGRecentSearchesPanel - panel historii ostatnich wyszukiwań (opcjonalnie)

## Sposób podpięcia do preview
- Wariant G jest wyświetlany w HomePreviewShell jako ekran z paskiem wyszukiwania
- Przełączanie między wariantami przez HomeVariantSwitcher
- Search bar zadeklarowany jako stan wirtualny, przykładowe frazy są hardcoded

## Kryteria akceptacji
- [ ] Pasek wyszukiwania widoczny na samym górze ekranu
- [ ] Ikona lupy znajduje się po lewej stronie paska
- [ ] Placeholder "Czego szukasz?" widoczny w pasku (lub przykładowa fraza)
- [ ] Minimum 3 przykładowe frazy pod paskiem jako szybkie sugerowane wyszukiwania
- [ ] Tap w pasek wyszukiwania otwiera klawiatury
- [ ] Animation focus i rozszerzanie paska (250ms)
- [ ] Przykładowe frazy przyciskowe do szybkiego wyszukiwania
- [ ] Back/klawisz anulowania zamyka klawiatury i wraca do Home
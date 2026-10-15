# Home Variant A - Swipe Deck Decisions

## Cel wariantu
Pokazać użytkownikowi jedną ofertę na raz w formie przewijanych kart, umożliwiając szybkie przekswipeowanie ofert "w lewo" (odrzucenie) lub "w prawo" (interes). Główna interakcja to gest swipe, idealny dla zapracowanych Mam, którzy chcą szybko przefiltrować oferty.

## Opisowa nazwa wariantu
Swipe deck decyzji

## Dlaczego pasuje do tej apki
Główny use case apki to dodawanie ogłoszeń "w 2 minuty" i przeglądanie ofert. Swipe deck decyzyjny pozwala użytkownikowi szybko ocenić ofertę bez konieczności czytania długich opisów - decyduje "na pierwszy rzut oka".

## Archetyp
Explorer / Decider

## Gęstość
Niska - jedna karta oferty na ekranie

## Pierwszy fokus wzroku
Górna karta oferty z zdjęciem pandy i podstawowym info (tytuł, cena/darmo)

## Visual direction
Dynamiczny, przygoda, "co dzisiaj znajdę?"

## ThemeData notes
Jasne kolory, akcent orangowy/pomarańczowy dla CTA "Dodaj ogłoszenie", okrągłe rogi kart, lekka cień na kartach

## Paleta kolorów
- Tło główne: jasny kremowy/biały
- Akcent CTA: pomarańczowy #FF9500
- Tekst primary: ciemny brązowy #333333
- Tekst secondary: szary #666666

## Typografia
- Nagłówek: Inter SemiBold 18px
- Treść karty: Inter Regular 14px
- Przyciski: Inter Medium 16px

## Komponenty i spacing
- Karta oferty: 16px padding we wszystkich krawędziach, zaokrąglone rogi 12px
- Przycisk FAB: 56x56 dp, kołowy kształt
- Margines między kartami w stacku: 8px

## Kształty, głębię i motion
- Kształt kart: border radius 12px
- Głęboka cień: elevation 4 przy tocarte, elevation 2 przy nartouc
- Motion: smooth swipe animation 200ms, fade in nowej karty po swipe

## Treatment głównego CTA
Floating Action Button po prawej dołu z ikoną "+", etykieta "Dodaj ogłoszenie". Primary action - tap w FAB otwiera ekran dodawania oferty.

## Informacje zostawione na Home
- Tylko jedna oferta na ekranie (aktualna do przewijania)
- FAB przycisk "Dodaj ogłoszenie"
- Tekst pomocniczy "Przeciągnij w lewo by odrzucić, w prawo by lubić"

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty po tapie w kartę
- Formularz dodawania oferty (krok po kroku)
- Profil użytkownika po tapie w awatar

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_a.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_card.dart` - karta oferty
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z SingleChildScrollView (lub ConstrainedBox dla height)
- Center lub Stack z jedną kartą w centrum
- FAB w prawym dolnym rogu
- Brak aplikbaru na tym ekranie (prosty ekran fokusu)

## Fake data
- Tytuł oferty: "Czyste buciki wielkoformatowe, wielkość 28"
- Cena: "0 zł (oddaj)"
- Zdjęcie: placeholder pandy w różowym ubranku
- Informacja o dzielnicy: "Centrum"

## Nawigacja
- Swipe left: odrzucenie oferty, pokazanie kolejnej
- Swipe right: polubienie/ofertacja, pokazanie komunikatu "Lubię to!"
- Tap w kartę: otwiera szczegóły oferty
- Tap w FAB: ekran dodawania oferty

## Główny gest i mikrointerakcje
- Swipe left/right z minimalną odległością 50px dla aktywacji
- Wibracja urządzenia przy aktywnym swipe
- Szybka animacja fade przy zmianie karty (150ms)
- Mikrointerakcja: delikatne powiększenie karty pod palcem (scale 1.05 podczas touch)

## Sub-ekrany lub placeholdery
- HomeVariantACardPlaceholder - placeholder podczas ładowania danych
- HomeVariantADetailScreen - ek szczegółów oferty po tapie

## Sposób podpięcia do preview
- Wariant A jest domyślnie wyświetlany w HomePreviewShell
- Przełączanie między wariantami przez HomeVariantSwitcher
- Każdy wariant implementuje interface `HomeVariantContract`

## Kryteria akceptacji
- [ ] Jedna karta oferty widoczna na ekranie
- [ ] Gest swipe działa płynnie w obie strony
- [ ] FAB "Dodaj ogłoszenie" jest dostępny i klikalny
- [ ] Animacja zmiany karty jest płynna (200ms max)
- [ ] Wibracja przy aktywnym swipie
- [ ] Po swipe w lewo: pokazana jest kolejna oferta
- [ ] Po swipe w prawo: pokazany jest komunikat "Lubię to!"
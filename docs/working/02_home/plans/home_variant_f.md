# Home Variant F - Social Feed

## Cel wariantu
Pokazać użytkownikowi feed społecznościowy w formie przewijanych kart, utrzymujący zaangażowanie przez codzienną lekką konsumpcję ofert. Główna wartość to nawyk powrotów do aplikacji - "co nowego?".

## Opisowa nazwa wariantu
Social Feed

## Dlaczego pasuje do tej apki
Użytkownicy są przyzwyczajeni do feedów społecznościowych - swipeable cards utrzymują ich zaangażowanie i sprawiają, że aplikacja wydaje się "żywa" z nowymi ofertami codziennie.

## Archetyp
Engager / Browser

## Gęstość
Średnia - jedna karta oferty na raz w formie przewijania

## Pierwszy fokus wzroku
Aktualna karta oferty z zdjęciem i krótkim opisem

## Visual direction
Social, dynamiczny, "co nowego?"

## ThemeData notes
Karte zaokrąglone, lekkie cienie, spójna animacja swipe, bright ale ciepłe kolory by nie męczyły oka przy długim przewijaniu

## Paleta kolorów
- Tło główne: białe #FFFFFF lub bardzo jasne #FAFAFA
- Karta oferty: białe #FFFFFF z białym tłem wewnątrz
- Aktywny stan przy swipe: żółty/pomarańczowy obramowanie #FF9500
- Tekst primary: ciemny brązowy #333333
- Tekst na karcie: szary #555555

## Typografia
- Tytuł oferty na karcie: Inter Medium 13px
- Opis na karcie: Inter Regular 11px (ograniczony do 2 linie)
- Data dodania: Inter Small 10px

## Komponenty i spacing
- Karta oferty: wysokość 180dp, szerokość pełna z padding 12px poziomo i pionowo
- Margines między kartami w feedzie: 8px poziomo i pionowo (przy stacku)
- Przy carousel: full width karty o wysokości 180dp

## Kształty, głębię i motion
- Kształt kart: border radius 10px
- Głęboka cień: elevation 1 przy static, elevation 2 przy najechanie/tap
- Motion: swipe animation 200ms lewo/prawo, fade nowej karty 150ms, entrance scale 0->1 200ms

## Treatment głównego CTA
"Dodaj swoją ofertę" na końcu feed'a lub na dole jako przycisk Floating Action Button. Primary CTA to dodawanie oferty na koniec przewijania.

## Informacje zostawione na Home
- Aktualna karta oferty (jedna na raz)
- Ikona "nowość" na karcie gdy oferta jest świeża (first 24h)
- Progress indicator "przewiń dalej" na dole

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty po swipe w lewo lub tapie
- Akcja "Lubię to!" / komentarz na karcie
- Profil użytkownika po tapie w awatar authora

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_f.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_feed_card.dart` - pojedyncza karta w feedzie
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z SingleChildScrollView lub CustomScrollView z SliverOverScroll
- Lista kart ofert w formie carousel/single scroll
- FAB "Dodaj ofertę" na dole ekranu (po przewińnięciu do końca)
- Może być aplikbar z title "Dziecięcy Lublin" lub brak (zależnie od implementacji)

## Fake data
- Karta 1: "Czyste buciki, 0 oz, Centrum, dodano wczoraj"
- Karta 2: "Deska do krojenia, 5 zł, Śródmieście, dodano 2 dni temu"
- Karta 3: "Wózek spacerowy, oddaj", lewa strona feed'a
- Karta 4: "Zabawka edukacyjna, 12 zł", prawa strona feed'a

## Nawigacja
- Swipe left/right: przewrót karty (next/previous ofert)
- Swipe down: odświeżenie feed'a lub pokazanie akcji "Dodaj ofertę"
- Tap w kartę: otwarcie szczegółów oferty z opcjami "Lubię to" / komentarz
- Tap w ikonę autora: profil użytkownika
- Pull-to-refresh: odświeżanie feed'a

## Główny gest i mikrointerakcje
- Swipe left/right: minimalna odległość 50px dla aktywacji, spryng inertia
- Mikrointerakcja: delikatne wibracje przy aktywnym swipie
- Animation: fast swipe 150ms, fade nowej karty 150ms
- Scale mikro: karta slightly enlarges (1.02x) podczas touch

## Sub-ekrany lub placeholdery
- HomeVariantFFeedCardPlaceholder - placeholder karty oferty
- HomeVariantFFeedEmptyPlaceholder - placeholder gdy brak ofert
- HomeVariantFDetailScreen - ek szczegółów oferty
- HomeVariantFProfileScreen - profil użytkownika

## Sposób podpięcia do preview
- Wariant F jest wyświetlany w HomePreviewShell jako feed społecznościowy
- Przełączanie między wariantami przez HomeVariantSwitcher
- Feed zadeklarowany jako stan wirtualny, symulowane karty z danymi fake

## Kryteria akceptacji
- [ ] Feed wyświetla karty ofert po jednej na raz
- [ ] Gest swipe działa płynnie w obie strony
- [ ] Animacja przewracania karty jest płynna (150-200ms)
- [ ] FAB "Dodaj ofertę" widoczny na dole po przewińnięciu
- [ ] Ikona "nowość" pojawia się na świeżych ofertach (pierwsze 24h)
- [ ] Mikrointerakcja haptics przy aktywnym swipie
- [ ] Pull-to-refresh odświeża feed
- [ ] Tap w kartę otwiera szczegóły oferty
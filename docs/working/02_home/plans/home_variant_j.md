# home_variant_j.md

## Cel
Minimalist with Pandas – absolutna czystość, minimum elementów, dwa pandas jako główna oznaka. Maximalizacja czystości, dwa pandas jako główna oznaka, absolutne minimum informacji na ekranie.

## Opisowa nazwa wariantu
Minimalist with Pandas

## Dlaczego pasuje do tej apki
Maximalizacja czystości, dwa pandas jako główna oznaka, absolutne minimum informacji na ekranie. Dla użytkowników którzy cenią minimalizm i szybki dostęp do głównej funkcji bez rozpraszania uwagi setkami elementów.

## Archetyp
Minimalizm

## Gęstość
Bardzo niska – dwa pandas + bardzo mała liczba informacji

## Pierwszy fokus wzroku
Środek ekranu – dwa pandas

## Visual direction
Białe tło, dwa pandas w centrum, minimalny tekst, ikony kategorii jako tiny odgałęzienia, duży przyciel "+" na dole

## ThemeData notes
Czysta biel, dwa kolory (niebieski/pomarańczowy) dla pandas, szary tekst, zero dodatkowych kolorów

## Paleta kolorów
- Tło główne: białe (#FFFFFF)
- Dwa pandas: niebieski (#4A90E2) i różowy (#FFB6C1)
- Szary tekst: #757575

## Typografia
- Wielki tekst "Dziecięcy Lublin": Display Large, wag 800, center
- Małe liczby, ikony kategorii jako linie: Caption, wag 400
- Tekst pomocniczy: Body Small, wag 400

## Komponenty i spacing
- Dwa pandas centered: zajmują 30% wysokości ekranu, odstęp pionowy między elementami 48px
- Duży przyciel "+" na dole centered: min 48x48dp, colocado na środku ekranu
- Ogromne marginesy po bokach ekranu: 48px po lewej i prawej

## Kształty, głębią i motion
- Delikatne pulse na pandasach: 3s loop, subtelne
- Fade-in przy appear: 200ms
- Przyciel "+" delikatnie powiększa przyciśnięcia: 1.05x przez 0.1s

## Treatment głównego CTA
Główny CTA to "+ Dodaj ofertę" jako jedyny duży element na ekranie poniżej pandas. Jedyne duże elementy na całym ekranie – skupienie absolutnej uwagi na jednej akcji.

## Hierarchy contract
1. Jeden dominujący focie: dwa pandas centered (30% wysokości)
2. Jedyjny drugi focie: jedyny duży CTA poniżej (pozostali)
3. Czego styl nie może podbić do tej samej wagi: żadnych chmur kategorii, żadnych kart ofert, żadnych długich tekstów, tylko absolutne minimum

## Informacje zostawione na Home
- Tytuł aplikacji: "Dziecięcy Lublin"
- Dwa pandas centered center ekranu
- Jeden duży CTA "+ Dodaj ofertę" na dole centered
- Minimalny tekst krawędziowy (liczby kategorii jako tiny linie na krawędziach)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis oferty (opis, cena, stan)
- Multiple zdjęcia oferty
- Dane kontaktowe (anonymizowane)

## Struktura plików
- `lib/features/home/widgets/pandas_center.dart` – pandas centered center ekranu
- `lib/features/home/widgets/fab_bottom.dart` – przyciel na dole centered
- `lib/features/home/ui/screens/home_screen.dart` – główny ekran Home
- `lib/features/home/models/minimal_model.dart` – model minimalny

## Układ ekranu
- Środek ekranu: dwa pandas centered (30% wysokości ekranu)
- Dolny pasek: duży przyciel "+ Dodaj ofertę" centered na dole ekranu
- Ogromne marginesy po bokach ekranu (48px po lewej i prawej)

## Fake data
- Dwa pandas centered: niebieski "Basia", różowa "Zosia", trzymają baloniki
- Duży przyciel "+ Dodaj ofertę" na dole centered
- Ogromne marginesy po bokach ekranu (48px)

## Nawigacja
- Tap w pandas centered → szczegóły oferty bottom sheet
- Tap w przyciel "+ Dodaj ofertę" → otwórz ekran dodawania oferty

## Gesty i mikrointerakcje
- Tap w pandas centered → animacja, szczegóły oferty
- Tap w przyciel "+ Dodaj ofertę" → otwórz ekran dodawania oferty

## Sposób podpięcia do preview
HomePreviewShell pokazuje pandas centered + duży przyciel na dole do testowania tapów i nawigacji.

## Kryteria akceptacji
- [ ] dwa pandas centered center ekranu są widoczne i rozpoznawalne
- [ ] duży przyciel "+ Dodaj ofertę" na dole centered jest aktywny
- [ ] ogromne marginesy po bokach ekranu (48px) są obecne
- [ ] design wygląda równo w orientacjach portrait i landscape
- [ ] animacja delikatnego pulse na pandasach jest płynna (60fps)
- [ ] żadnych błędów w wyświetlaniu kolorów (pełne wartości hex 8-cyfrowe)
- [ ] aplikacja nie zawiera żadnych martwych importów ani nieużywanych widgetów
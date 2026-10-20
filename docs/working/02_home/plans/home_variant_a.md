# home_variant_a.md

## Cel
Przedstawienie rzeczy do oddania lub zdobycia poprzez swipe decisions - użytkownik przeciska karty w lewo lub w prawo, podobnie jak w aplikacjach datingowych.

## Opisowa nazwa wariantu
Swipe deck decyzji

## Dlaczego pasuje do tej apki
Użytkownikom Lublińszczyzny zależy na szybkim przeglądzeniu ofert bez konieczności czytania długich opisów. Swipe jest naturalny dla mobilnych urządzeń i pozwala szybko ocenić wartość rzeczy.

## Archetyp
Decyzja / Selekcja

## Gęstość
Niska - jeden element na ekranie w głównym widoku

## Pierwszy fokus wzroku
Pionowy kartik z przyciskiem akcji swipe

## Visual direction
Przejrzysty, duże karty, minimal tekst, wyraźna animacja swipe

## ThemeData notes
Jasne tło, mocne akcenty kolorystyczne, duża typografia dla tytułów kart, mniejsza dla informacji pomocniczych

## Paleta kolorów
- Tło główne: jasne kremowe (#FFF8F0)
- Akcent główny: ciepły pomarańcz (#FF8A65)
- Akcent pomocniczy: morska zieleń (#88C0D0)
- Tekst primary: ciemny brąz (#5D4037)
- Tekst secondary: szary (#7D858E)

## Typografia
- Nagłówek: Display Large, wag 700
- Tekst karta: Body Medium, wag 500
- Tekst pomocniczy: Caption, wag 400

## Komponenty i spacing
- Kartą główną z padded marginem 24px
- Przyciskami akcji min 48x48px
- Espacing poziome: 16px wewnątrz karty, 24px między kartami
- Espacing pionowe: 12px w treści karty

## Kształty, głębia i motion
- Radius karty: 12px
- Elevation: 2dp w stanie nieruchomym, 4dp przy najechaniu
- Animacja swipe: 200ms smooth drag, 150ms snap back przy cofnięciu, 200ms tilt przy aktywnym swipingu

## Treatment głównego CTA
Główny CTA to sam gest swipowania - wizualna strzałka wskazująca kierunek + napis "Daję" / "Szukam" na dole ekranu

## Informacje zostawione na Home
- Tytuł rzeczy (krótki, max 40 znaków)
- Miniatura zdjęcia
- Stan rzeczy (dostępna, oddana, reserved)
- Cena opcjonalna

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny opis rzeczy
- Multiple zdjęcia
- Dane kontaktowe
- Lokalizacja dzielnicy

## Struktura plików
- `lib/features/home/ui/widgets/swipe_card.dart` - główny widget karty do swipowania
- `lib/features/home/ui/widgets/swipe_controls.dart` - przyciski directions (left/right)
- `lib/features/home/models/item_model.dart` - model rzeczy do przeciągania

## Układ ekranu
- Górny pasek z tytułem aplikacji i ikoną powiadomień
- Środek: główny swipe deck z kartami
- Dolny pasek z przyciskami alternatywnymi lub profilem

## Fake data
- 5 przykładowych rzeczy do oddania: "Stolik dziecięcy", "Zestaw klocki", "Rower 16'", "Książka bajkowa", "Zabawka pluszowa"
- Każda z unikalnym zdjęciem placeholder'owym i unikalnym tytułem

## Nawigacja
- Swipe left: "Oddaj/przekaż komuś innemu"
- Swipe right: "Weź dla siebie / Zainteresuj się"
- Tap w kartę: otwórz szczegóły bottom sheet

## Gesty i mikrointerakcje
- Drag horizontal: przesuwanie karty w lewo/prawo
- Prędkość zależna od szybkości przesunięcia palcem
- Hover state: karta lekko się powiększa przy najechaniu
- Snap animation: karta "zjada" w wskazanym kierunku

## Sposób podpięcia do preview
HomePreviewShell pokazuje carousel z fetchowymi kartami swipe do testowania gestów.

## Kryteria akceptacji
- [ ] Użytkownik może swipe lewo prawą kartę płynnym gestem
- [ ] Karta snapuje w odpowiednim kierunku przy puśnięciu
- [ ] Animacja tilt podczas aktywnego swipingu
- [ ] Stan karty aktualizuje się po akcji (done/pending)
- [ ] Bottom sheet z szczegółami otwiera się po tapie w kartę
- [ ] Minimalna 3 karty w decku jednocześnie
- [ ] Gesty działają na obu orientacjach (portrait/landscape)
# DESIGN.md - Home: Swipe deck decyzji

## Kierunek wizualny
Przejrzysty, mobilny design skupiony na swipingu kart. Użytkownik szybko przegląda oferty rzeczy dziecięcych, przeciskając w lewo lub w prawo. Design eliminuje zbędny szum i kieruje uwagę na główną akcję.

## Kolory
- Tło główne: jasne kremowe (#FFF8F0)
- Akcent główny: ciepły pomarańcz (#FF8A65)
- Akcent pomocniczy: morska zieleń (#88C0D0)
- Tekst primary: ciemny brąz (#5D4037)
- Tekst secondary: szary (#7D858E)

## Typografia
- Nagłówek: Display Large, wag 700
- Tekst karta: Body Medium, wag 500
- Tekst pomocniczy: Caption, wag 400

## Spacing
- Espacing poziome: 16px wewnątrz karty, 24px między kartami
- Espacing pionowe: 12px w treści karty, 24px margins na zewnątrz
- Padding wewnątrz karty: 24px

## Komponenty
- Swipe Card: główna karta do przeciągania, radius 12px, elevation 2dp (nieruchomy), 4dp (najechanie)
- Przyciski akcji: min 48x48px, kontrastowe na tle
- Ikony: rozpoznawalne, wspierające nawigację

## Kształty, głębia i motion
- Radius karty: 12px
- Elevation: 2dp stały, 4dp przy najechaniu
- Animacja swipe: 200ms smooth drag, 150ms snap back przy cofnięciu, 200ms tilt przy aktywnym swipingu
- Hover state: karta lekko się powiększa przy najechaniu

## Primary focus
Główny fokus to pojedyncza karta do swipowania. Użytkownik wie od razu, gdzie patrzeć i jaki gest wykonać.

## Primary CTA
Główny CTA to gest swipowania:
- Wizualna strzałka wskazująca kierunek (lewo/prawo)
- Napis "Daję" / "Szukam" na dole ekranu
- Minimalny tekst, maksymalna czytelność

## CTA treatment
- Kolor: ciepły pomarańcz (#FF8A65) na tle kremowym
- Rozmiar: wystarczający do wygodnego najechania palcem
- Styl: płynna animacja, sprzęganie z fizyką

## Hierarchy contract
1. Najważniejszy: karta do swipowania (centralna na ekranie)
2. Drugorzędne: pasek na górze (tytuł aplikacji, ikona powiadomień), dolny pasek (przyciski alternatywne/profile)
3. Czego styl nie może podbić do tej samej wagi: żadne ozdobniki, które rozpraszają uwagę od głównej karty

## Secondary surfaces
- Dolny pasek nawigacyjny (szary #7D858E)
- Ekrany bottom sheet (białe tło, zaokrąglone rogi)
- Ekrany szczegółów (białe tło, separacja za pomocą cienia)

## Anti-noise rules
- Nie dodawaj wielu elementów o tej samej wadze (jeśli wszystko jest ważne, nic nie jest ważne)
- Unikaj długiego tekstu na głównym ekranie Home
- Nie używaj kart, tekstów ani ozdobników bez celu
- Tekst na Home ogranicz do minimum: krótkie etykiety, liczby, statusy, ikony i czytelne akcje
- Styl musi wspierać fokus, nie dodawać szumu

## Z czego nie robić na kolejnych ekranach
- Raportów ani dashboardów na Home
- Wielu elementów o tej samej wadze wizualnej
- Głównej akcji rozpraszających elementów
- Długich opisów na głównym ekranie

## Zasady dla kolejnych ekranów
- Ekrany bottom sheet i detail screenów mogą mieć więcej tekstu i szczegółów
- Nawigacja między ekranami musi być intuicyjna po gestach swipowania
- Primary CTA na ekranach pozostalych powinien wynikać z kontekstu wywnego swipingu
- Ciemny motyw (Dark Mode) jako przyszłe feature Pro: ta sama paleta kolorów z nieco ciemniejszymi wartościami tła

## Wytyczne przyszły Dark Mode (feature Pro)
- Tło: ciemnoszare zamiast kremowego
- Akcent: ten sam pomarańcz #FF8A65 lub biały kontrast
- Komponenty: zachować te same radius i elevation scaled do ciemniejszego tła
- Mikrointerakcje: zachować tę samą czas trwania animacji
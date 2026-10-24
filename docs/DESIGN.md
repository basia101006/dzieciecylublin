# DESIGN.md - Home: Two pandas and category clouds

## Kierunek wizualny
Przejrzysty, przyjazny wizualnie design skupiony na dwóch pandach jako maskotce aplikacji "Dziecięcy Lublin". Użytkownik natychmiast widzi dwa pandy (niebieska i różowa) trzymające baloniki, co buduje rozpoznawalność marki i ciepło. Chmury kategorii pozwalają szybko nawigować, a słońce i uśmiechnięte buźki dodają pozytywnej energii.

## Kolory
- Tło główne: białe (#FFFFFF)
- Niebieski (panda braciszek): #4A90E2
- Różowy (panda siostrzyczka): #FFB6C1
- Zielony (kategoria "Opieka zdrowotna"): #88C0D0
- Pomarańczowy (kategoria "Platforma Sprzedażowa"): #FF8C00
- Fioletowy (kategoria "Zajęcia dodatkowe"): #9C27B0
- Pomarańczowy (kategoria "Korepetycje"): #FF5722
- Szary tekst: #5D4037
- Białe elementy: #FFFFFF
- Szary średni: #757575

## Typografia
- Nagłówek aplikacji: Display Large, wag 700, center
- Tytuły kategorii: Body Medium, wag 500
- Tekst oferty: Caption, wag 400
- Tekst sekundarny: Label, wag 400

## Spacing
- Espacing pionowe między pandas: 24px
- Espacing poziome między chmurkami kategorii: 16px
- Promień pandas: 24px
- Promień chmur kategorii: 16px
- Padding wewnątrz komponentów: 16px

## Komponenty
- Panda-widget: główna postać do rozpoznawalności marki
- Chmury kategorii: wizualny podział na obszary funkcjonalności
- Słońce i uśmiechnięte buźki: dodatkowe elementy budujące nastrojowość
- Przyciel "+ Dodaj rzecz": główny akcent akcji

## Kształty, głębią i motion
- Radius pandas: 24px (okrągłe, miękkie krawędzie)
- Elevation pandas: 4dp stały, 6dp przy najechaniu
- Animacja pandas: delikatne pływanie pionowe (2s loop), mruganie oczami co 3s
- Chmury:unoszą się lentekrotnie w lewo/w prawo (1.5s loop)
- Słońce: delikatne mruganie co 4s
- Przyciśnięcie pandas: małe wibracje wibracyjne

## Primary focus
Główny fokus to dwa pandas w centrum ekranu – natychmiastowy rozpoznawalny znak rozpoznawczy aplikacji.

## Primary CTA
Główny CTA to "+ Dodaj rzecz" umieszczony na dole środkiem ekranu, okrągły przycisk z ikoną plusa. Alternatywnie – tap w którąkolwiek panda otwiera bottom sheet z ofertami.

## CTA treatment
- Kolor: zielony (#4CAF50) lub pomarańczowy (#FF5722) w zależności od kontekstu
- Rozmiar: min 48x48dp
- Styl: okrągły przycisk z ikoną plusa i tekstem "Dodaj rzecz"

## Hierarchy contract
1. Najważniejszy: dwa pandas w centrum ekranu
2. Drugorzędne: chmury kategorii u góry i na boku, słońce i buźki między chmurkami
3. Czego styl nie może podbić do tej samej wagi: żadnych gąszczu wizualnego, długiego tekstu, elementów rywalizujących o uwagę użytkownika

## Anti-noise rules
- Nie dodawaj wielu elementów o tej samej wadze (jeśli wszystko jest ważne, nic nie jest ważne)
- Unikaj długiego tekstu na głównym ekranie Home
- Nie używaj chmur kategorii, kart ani tekstów bez celu
- Tekst na Home ogranicz do minimum: krótkie etykiety, liczby, statusy, ikony i czytelne akcje
- Styl musi wspierać fokusa, nie dodawać szumu

## Z czego nie robić na kolejnych ekranach
- Raportów ani dashboardów na Home
- Wielu elementów o tej samej wadze wizualnej
- Głównej akcji rozpraszających elementów
- Długich opisów na głównym ekranie

## Zasady dla kolejnych ekranów
- Ekrany bottom sheet i detail screenów mogą mieć więcej tekstu i szczegółów
- Navigacja między ekranami musi być intuicyjna po gestach
- Primary CTA na ekranach pozostalych powinien wynikać z kontekstu wywnego pandas i chmur
- Ciemny motyw (Dark Mode) jako przyszłe feature Pro: ta sama paleta kolorów z nieco ciemniejszymi wartościami tła

## Wytyczne przyszły Dark Mode (feature Pro)
- Tło: ciemnoszare zamiast białego
- Akcent: ten sam niebieski #4A90E2 lub różowy #FFB6C1
- Komponenty: zachować te same radius i elevation skalowane do ciemniejszego tła
- Mikrointerakcje: zachować tę samą czas trwania animacji
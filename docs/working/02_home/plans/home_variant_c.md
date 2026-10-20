# home_variant_c.md

## Cel
Przedstawienie rzeczy poprzez quick action focal - jeden wyraźny główny przycisk akcji, który od razu mówi użytkownikowi co ma zrobić. Minimalizm i fokusa.

## Opisowa nazwa wariantu
Quick action focal

## Dlaczego pasuje do tej apki
Użytkownicy doceniają przejrzystość - "co teraz robić?". jeden główny cel eliminuje decyzyjny szum i kieruje uwagę bezpośrednio do najważniejszej akcji - dodania rzeczy lub przeglądania ofert.

## Archetyp
Celowy działanie / Fokalizacja

## Gęstość
Bardzo niska - jeden główny element na ekranie, dużo przestrzeni białej

## Pierwszy fokus wzroku
Środek ekranu - dominujący przycisk CTA

## Visual direction
Minimalistyczny design, dużo przestrzeni wokół fokusa, jeden wyraźny akcent kolorystyczny

## ThemeData notes
Jasne tło, jeden mocny akcent, duży przycisk CTA, małe ilości tekstu, surowa typografia

## Paleta kolorów
- Tło główne: białe (#FFFFFF) lub bardzo jasne szare (#FAFAFA)
- Akcent główny: jeden wyraźny kolor (np. zieleń #4CAF50 lub pomarańcz #FF9800)
- Tekst primary: ciemny (#212121)
- Tekst disabled: jasny szary (#757575)

## Typografia
- Nagłówek: Display XLarge, wag 800, centrowany
- Tekst CTA: Button Large, wag 700
- Tekst pomocniczy: Body Small, wag 400

## Komponenty i spacing
- Główny CTA przycisk: min 56x56 dp, pełna szerokość ekranu z paddingiem 24px z każdej strony
- Espacing: 48px między głównym elementem a resztą ekranu
- Żadnych dodatkowych komponentów na głównym ekranie poza tytułem aplikacji na górze

## Kształty, głębią i motion
- Radius przycisku: 8px (nieco ostry), lub 16px dla bardziej okrągłego wariantu
- Elevation: 4dp stały przycisku CTA
- Animacja: 200ms scale down przy najechaniu, 300ms fade przy akcji

## Treatment głównego CTA
Główny CTA to duży przycisk z ikoną i tekstem: "+ Dodaj rzecz" lub "Przeglądaj oferty". Przycisk ma kontrastowy kolor na tle białym, lub białą czcionkę na kolorowym tle. Centralnie umieszczony, przyciąga wzrok.

## Informacje zostawione na Home
- Tytuł aplikacji na samej górze (krótki, 2-3 znaki)
- Ikona aplikacji lub logo
- Sam główny CTA przycisk
- Może minuta instrukcji "co dalej" jako subtelny tekst pod CTA

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny ekran wyboru: "Co robisz dzisiaj?" z opcjami: Dodaj rzecz, Przeglądaj, Moje rzeczy
- Bottom sheet z listą ostatnio dodawanych rzeczy

## Struktura plików
- `lib/features/home/ui/widgets/cta_button.dart` - główny widget przyciska CTA
- `lib/features/home/ui/screens/home_minimal_screen.dart` - główny ekran Home w tym wariancie
- `lib/features/home/models/minimal_model.dart` - uproszczony model stanu

## Układ ekranu
- Górny pasek: tytuł aplikacji lewy górny róg, ikona prawa górny róg (opcjonalnie)
- Środek: pusty space z koncentracją na głównym CTA przycisku wyśrodkowanym
- Dolny pasek: pusty lub subtelny tekst instruktażowy

## Fake data
- Jeden przykładowy CTA przycisk: "+ Dodaj rzecz" jako główny element testowy
- Tytuł aplikacji: "Lublin" lub ikona marker miasta

## Nawigacja
- Tap w CTA: otwórz wybór akcji bottom sheet ("Dodaj rzecz", "Przeglądaj oferty", "Moje rzeczy")
- Swipe w dół: zamknięcie bottom sheet bez akcji
- Inne gesty: minimalne, unikane na głównym ekranie

## Gesty i mikrointerakcje
- Tap w CTA: natychmiastowa odpowiedź (skala 0.95 na 0.1s, potem otwarcie bottom sheet)
- Hover/press effect: subtelne powiększenie przyciśnięcia
- Animacja pojawiania się bottom sheet: 200ms slide up z eased curve

## Sposób podpięcia do preview
HomePreviewShell pokazuje centered CTA przycisk "+ Dodaj rzecz" do testowania tapów i reakcji na akcję.

## Kryteria akceptacji
- [ ] Gówny CTA przycisk jest wizualnie wyodrębniony i przyciąga wzrok
- [ ] Tap w CTA otwiera bottom sheet z opcjami akcji w 300ms
- [ ] Ekran nie zawiera żadnych innych elementów rywalizujących o uwagę użytkownika
- [ ] Przycisk ma odpowiedni target touch (min 48x48dp)
- [ ] Animacja najechania i akcji jest płynna
- [ ] Design wygląda równo w orientacjach portrait i landscape (główny CTA zachowuje centralne rozmieszczenie)
- [ ] Tekst na przycisku jest krótki i czytelny (max 3 słowa)
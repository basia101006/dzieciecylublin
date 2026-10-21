# home_variant_d.md

## Cel
Ekran główny z fokusu na jednej głównej akcji (primary CTA) – przyciel "+ Dodaj rzecz" – z dwoma pandas w rogach jako maskotka aplikacji. Minimalistyczny design bez rozpraszających elementów.

## Opisowa nazwa wariantu
Focal CTA with Pandas

## Dlaczego pasuje do tej apki
Użytkownicy cenią przejrzystość – "co mam teraz zrobić?". Jeden główny cel eliminuje decyzyjny szum i kieruje uwagę bezpośrednio do najważniejszej akcji – dodania rzeczy lub przeglądania ofert. Pandas w rogach dodają ciepła i rozpoznawalności marki bez zabierania uwagi.

## Archetyp
Celowe działanie / Fokalizacja

## Gęstość
Bardzo niska – jeden główny element na ekranie, dużo przestrzeni białej

## Pierwszy fokus wzroku
Środek ekranu – dominujący przyciel CTA

## Visual direction
Minimalistyczny design, dużo przestrzeni wokół fokusa, jeden wyraźny akcent kolorystyczny (zielony lub pomarańczowy), pandas w rogach jako subtelna dekoracja

## ThemeData notes
Jeden kolor akcentu na tle neutralnym, duży przyciel CTA, mała ilość tekstu, surowa typografia

## Paleta kolorów
- Tło główne: białe (#FFFFFF) lub bardzo jasne szare (#FAFAFA)
- Akcent główny: jeden wyraźny kolor (zielony #4CAF50 lub pomarańczowy #FF5722)
- Tekst primary: ciemny (#212121)
- Tekst disabled: jasny szary (#757575)

## Typografia
- Nagłówek: Display XLarge, wag 800, center
- Tekst CTA: Button Large, wag 700
- Tekst pomocniczy: Body Small, wag 400

## Komponenty i spacing
- Główny CTA przyciel: min 56x56 dp, pełna szerokość ekranu z paddingiem 24px z każdej strony
- Espacing: 48px między głównym elementem a resztą ekranu
- Żadnych dodatkowych komponentów na głównym ekranie poza tytułem aplikacji na górze
- Pandasy w rogach: promień 20px, oddalone od rogu o 32px, elevated 2dp

## Kształty, głębią i motion
- Radius przyciela: 8px (nieco ostry), lub 16px dla bardziej okrągłego wariantu
- Elevation: 4dp stały przyciel
- Animacja: 200ms scale down przy najechaniu, 300ms fade przy akcji
- Powiększenie przyciśnięcia przyciela: 0.95x przez 0.1s, powrót do 1.0x

## Treatment głównego CTA
Główny CTA to duży przyciel z ikoną i tekstem: "+ Dodaj rzecz" lub "Przeglądaj oferty". Przyciel ma kontrastowy kolor na tle białym, lub białą czcionkę na kolorowym tle. Centralnie umieszczony, przyciąga wzrok. Pandasy w rogach są subtelne – nie konkurują o uwagę z przycieniem.

## Hierarchy contract
1. Jeden dominujący fokus: główny przyciel CTA
2. Wszystko drugie: pandas w rogu ekranu jako decoration, informacja na dole o liczbie ofert
3. Czego styl nie może podbić do tej samej wagi: żadnych elementów rywalizujących o uwagę użytkownika z głównym przycieniem, żadnych długich opisów na głównym ekranie, żadnych chmur kategorii

## Informacje zostawione na Home
- Tytuł aplikacji na samej górze (krótki, 2-3 znaki)
- Ikona aplikacji lub logo
- Sam główny CTA przyciel
- Może minuta instrukcji "co dalej" jako subtelny tekst pod CTA
- Pandasy w rogach ekranu jako maskotka w małej skali

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełny ekran wyboru: "Co robisz dzisiaj?" z opcjami: Dodaj rzecz, Przeglądaj, Moje rzeczy
- Bottom sheet z listą ostatnio dodawanych rzeczy

## Struktura plików
- `lib/features/home/ui/widgets/fab_button.dart` – główny widget przyciela FAB
- `lib/features/home/ui/screens/home_minimal_screen.dart` – główny ekran Home w tym wariancie
- `lib/features/home/models/minimal_model.dart` – uproszczony model stanu

## Układ ekranu
- Górny pasek: tytuł aplikacji lewy górny róg, ikona prawa górny róg (opcjonalnie)
- Środek: pusty space z koncentracją na głównym CTA przyciel wyśrodkowanym
- Dolny pasek: pusty lub subtelny tekst instruktażowy
- Dolne rogi: pandas jako maskotka aplikacji w skali 1/4 rozmiaru ekranu

## Fake data
- Jeden przykładowy CTA przyciel: "+ Dodaj rzecz" jako główny element testowy
- Tytuł aplikacji: "Lublin" lub ikona marker miasta
- Pandasy w rogach: skryptowe nazwy "Basia" i "Zosia"

## Nawigacja
- Tap w CTA: natychmiastowa odpowiedź (skala 0.95 na 0.1s, potem otwarcie bottom sheet)
- Swipe w dół: zamknięcie bottom sheet bez akcji
- Inne gesty: minimalne, unikane na głównym ekranie

## Gesty i mikrointerakcje
- Tap w CTA: natychmiastowa odpowiedź (skala 0.95 na 0.1s, potem otwarcie bottom sheet)
- Hover/press effect: subtelne powiększenie przyciśnięcia
- Animacja pojawiania się bottom sheet: 200ms slide up z eased curve

## Sposób podpięcia do preview
HomePreviewShell pokazuje centered CTA przyciel "+ Dodaj rzecz" do testowania tapów i reakcji na akcję.

## Kryteria akceptacji
- [ ] Gówny przyciel CTA przyciel jest wizualnie wyodrębniony i przyciąga wzrok
- [ ] Tap w CTA otwiera bottom sheet z opcjami akcji w 300ms
- [ ] Ekran nie zawiera żadnych innych elementów rywalizujących o uwagę użytkownika
- [ ] Przyciel ma odpowiedni target touch (min 48x48dp)
- [ ] Animacja najechania i akcji jest płynna
- [ ] Design wygląda równo w orientacjach portrait i landscape (główny przyciel zachowuje centralne rozmieszczenie)
- [ ] Tekst na przycieliu jest krótki i czytelny (max 3 słowa)
- [ ] Pandasy w rogu nie konkurują o uwagę z głównym przyciem
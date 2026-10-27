# Home Variant B - Category Priority Bottom Tabs

## Cel wariantu
Wyświetlenie zakładek na samej górze ekranu z wyborem kategorii na dole. Użytkownik najpierw wybiera kategorię, a następnie widzi powiązane z nią oferty. Platforma Sprzedażowa jako pierwsza zakładka na górze.

## Opisowa nazwa wariantu
Category Priority Bottom Tabs

## Dlaczego pasuje do tej apki
Dla aplikacji mobilnej intuicyjna nawigacja na górze z zakładkami (tabs) jest wzorcem znanym użytkownikom. Umieszczenie wyboru kategorii na dole ekranu pozwala na łatwe przewijanie treści w głównym obszarze bez konieczności sięgania na górę ekranu po raz kolejny. Platforma Sprzedażowa jako pierwsza zakładka natychmiast komunikuje cel aplikacji.

## Archetyp
Navigation / Bottom

## Gęstość
Niska - jeden wiersz zakładek na górze + główny obszar pod spodem. Użytkownik widzi tylko aktywną kategorię na raz, co zmniejsza kognitywny próg.

## Pierwszy fokus wzroku
Wybór kategorii na dole ekranu (przyciąganie uwagi przez kontrastowy kolor aktywnej zakładki).

## Główne CTA
"+ Dodaj rzecz" pojawia się po wybraniu kategorii, jako aktywny przyciel na dole ekranu. Na samej górze widoczna jest aktywna zakładka kategorii.

## Visual direction
Sticky tabs na górze ekranu, które śledzą przewijanie lub pozostają na miejscu. Pod spodem dynamiczne ładowanie ofert po wybraniu kategorii. Animacja przejścia przy zmianie zakładki.

## ThemeData notes
- Motyw jasny z kontrastowymi zakładkami
- Aktywna zakładka: wyróżniony kolor tła (#5D4037) i tekst
- Nieaktywne zakładki: przezroczyste lub cieńszy kolor tła
- Ikony kategorii w zakładkach po 20px, nazwa tekstowa po prawej

## Paleta kolorów
- Primary: #5D4037 (brązowy - tło aktywnej zakładki)
- Secondary: kolory każdej z 10 kategorii jako tło niewybranej zakładki (przeźroczyste shades)
- Background: #FFFFFF
- On Primary: #FFFFFF (tekst na aktywnej zakładce)
- On Secondary: #212121 (tekst w ofertach)

## Typografia
- Nagłówek główny: 28px, FontWeight.bold, górna część ekranu
- Tytuł zakładki: 14px, FontWeight.w600, wewnątrz każdej zakładki
- Treść ofert: 16px, FontWeight.normal

## Komponenty i spacing
- Zakładki na górze: wysokość 48px, width: podzielone równo na 10 (lub mniej je niektóre kategorie są grupowane)
- Odstęp między zakładkami: 2px
- Padding poziomy: 16px
- Główna zawartość: padding 16px górnie, 0 dołu (przed przycilem)
- Przyciel "+ Dodaj rzecz": na środku doło, width: double.infinity, pojawia się po wybraniu kategorii

## Kształty, głębia i motion
- Border radius: 8px dla zakładek
- Box shadow: 0 2px 4px Colors.black12 dla nieaktywnych zakładek, brak dla aktywnej
- Motion: Tab swipe animation 200ms przy zmianie aktywnej zakładki, fade-in ofert 300ms

## Treatment głównego CTA
"+ Dodaj rzecz" pojawia się dynamicznie po wybraniu kategorii:
- Pojawienie się: slide-up 300ms zanimacją ease
- Kolor: #5D4037 (brązowy), tekst: Colors.white
- Shape: BorderRadius.circular(24)
- Animation: scale 0.95→1.0 przy najechaniu

## Informacje zostawione na Home
- 10 zakładek na górze ekranu (Platforma Sprzedażowa jako pierwsza po lewej)
- Nagłówek "Dziecięcy Lublin" na samej górze (lub pod zakładkami)
- Placeholder obszaru treści (puste stanę oczekiwania na wybór kategorii)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Po wybraniu zakładki → ekran ofert dla wybranej kategorii
- Szczegóły oferty na ekranie szczegółowym
- Filter options (dzielnica, cena, stan) na bottom sheet po wybraniu oferty

## Strukturę plików
```
lib/features/home/ui/temporary_widgets/variants/home_variant_b.dart
lib/features/home/ui/widgets/bottom_tabs_bar.dart (nowy widget zakładek)
lib/features/home/ui/widgets/category_content_area.dart (obszar treści pod zakładkami)
```

## Układ ekranu
1. Góra: Nagłówek "Dziecięcy Lublin" (opcjonalnie, lub pod zakładkami)
2. Środek: 10 zakładek horizontal scrolling lub fixed tabs na górze
3. Dół: Przyciel "+ Dodaj rzecz" pojawia się po wybraniu kategorii (lub stan początkowy "wybierz kategorię")

## Fake data
- 10 zakładek z nazwami kategorii (Platforma Sprzedażowa jako pierwsza)
- Każda zakładka ma ikonę reprezentującą kategorię
- Przy początkowym stanie: tekst "Wybierz kategorię aby zobaczyć oferty"
- Po wybraniu: lista ofert dla wybranej kategorii (fake data: 3-5 ofert na start)

## Nawigacja
- Tapping w zakładkę → zmiana aktywnej zakładki, załadowanie ofert dla tej kategorii
- Swipe left/right między zakładkami (opcjonalnie)
- "+ Dodaj rzecz" pojawia się po wybraniu kategorii

## Główny gest i mikrointerakcje
- Primary gesture: Tapping w zakładkę kategorii
- Micro-interactions:
  - Tab change animation 200ms (scale-down/up, color transition)
  - Ripple effect przy tapping w przyciel "+ Dodaj rzecz" (pojawia się po wyborze)
  - Fade-in ofert 300ms po zmianie zakładki
  - Slide-down przy ukryciu przyciela przy przewijaniu w górę (opcjonalnie)

## Sub-ekrany lub placeholdery
- HomeVariantBScreen (preview shell z zakładkami)
- Category offers screen po wyborze zakładki (placeholder)
- Add listing screen

## Kryteria akceptacji
- [ ] 10 zakładek widocznych na górze ekranu
- [ ] Platforma Sprzedażowa jako pierwsza zakładka po lewej
- [ ] Wybór zakładki powoduje załadowanie ofert dla tej kategorii
- [ ] "+ Dodaj rzecz" pojawia się po wybraniu kategorii
- [ ] Animacje przejścia między zakładkami są płynne
- [ ] Layout dostosowuje się do różnych szerokości ekranu
- [ ] Tekst i elementy są czytelne
- [ ] Brak błędów flutter analyze
- [ ] Stateless początkowo, aktywność po wyborze kategorii

## Sposób podpięcia do preview
- Plik: `lib/features/home/ui/temporary_widgets/variants/home_variant_b.dart`, klasa `HomeVariantBScreen`.
- Podpięcie: `HomeScreen` → `HomePreviewShell` → `HomeVariantBScreen`; wybór wariantu przez manifest `docs/working/02_home/variant_manifest.md`.
- Stan aktywnej zakładki trzymany lokalnie (`StatefulWidget` + `setState`), bez Cubitów i backendu.

## Hierarchy contract
- Najważniejsze wizualnie: aktywna zakładka kategorii z treścią pod nią.
- Główne CTA: pill „+ Dodaj rzecz” pojawiający się po wyborze kategorii.
- Drugorzędne: pasek pozostałych zakładek oraz nagłówek „Dziecięcy Lublin”.
- Do tej samej wagi nie podbijamy: nieaktywnych zakładek ani nagłówka.

## Anti-noise
- Pokazujemy treść tylko jednej, aktywnej kategorii — bez mieszania list.
- Nie dodajemy opisów marketingowych ani ozdobników do zakładek.
- Fokus wspiera wyróżniona zakładka i jedno CTA po wyborze.
- Różnica od pozostałych: nawigacja zakładkami zamiast siatki, decku czy listy.

## Anty-klon
- Różni się od pozostałych modelem „wybierz zakładkę → zobacz treść”.
- Celowo nie robi: pełnej siatki kategorii ani swipe-decku na Home.
- Gest, który musi działać po implementacji: tap w zakładkę zmieniający aktywną kategorię.

## Don't make me think
- Pierwsze, co user widzi: aktywna zakładka Platformy Sprzedażowej i jej treść.
- Pierwsze, co ma zrobić: wybrać kategorię.
- Celowo ukryte poza Home: treści pozostałych kategorii, filtry, szczegóły ofert.
# Home Variant I - Recent Activity

## Cel wariantu
Pokazać użytkownikowi ostatnio dodane rzeczy, budując nawyk powrotów do aplikacji dzięki nowościom. Główna wartość to czasowość - "co się zmieniło?".

## Opisowa nazwa wariantu
Recent Activity

## Dlaczego pasuje do tej apki
Dzieci szybko wyrastają - nowe rzeczy pojawiają się codziennie, "co nowego" buduje powracalność do aplikacji. Użytkownik chce wiedzieć co fresh w ofertach.

## Archetyp
News Follower / Trend Tracker

## Gęstość
Średnia - lista ostatnio dodanych ofert

## Pierwszy fokus wzroku
Tekst "Co nowego?" + data ostatniej aktualizacji

## Visual direction
Czasowy, dynamiczny, "co się zmieniło?"

## ThemeData notes
Oznaczanie datą dodania, lekkie animacje przy pojawianiu się nowych ofert, czytelna hierarchia daty vs treści

## Paleta kolorów
- Tło główne: białe #FFFFFF
- Tytuł "Co nowego?": niebieski claro #E3F2FD (tło)
- Ostatnia aktualizacja: szary #777777
- Nowa oferta: wyróżniony zółty/pomarańczowy #FF9500 krawędź lub znaczek
- Tekst primary: ciemny brązowy #333333

## Typografia
- Tytuł "Co nowego?": Inter SemiBold 16px
- Nazwa oferty: Inter Medium 13px
- Data dodania: Inter Small 10px (po lewej stronie karty)

## Komponenty i spacing
- Sekcja "Co nowego?": height 100dp z nagłówkiem i pierwszą ofertą
- Element listy recent activity: height 72dp z padding 8px pionowo, padding horizontal 12px
- Margines między elementami listy: 6px
- Padding ekranu poziome: 16px

## Kształty, głębię i motion
- Kształt elementu karty: border radius 8px
- Głęboka cień: elevation 1 na kartach recent activity
- Motion: appear animation scale 0->1 150ms przy każdej nowej ofercie, pulse znaczek "nowość" gdy pojawia się nowa oferta w ciągu 24h

## Treatment głównego CTA
"Zobacz nowe oferty" jako przycisk odświeżania na dole sekcji. Primary CTA to odświeżanie listy i sprawdzenie nowości. Może też być ikona strzałki w górę przy nowych ofertach.

## Informacje zostawione na Home
- Sekcja "Co nowego?" z nagłówkiem i listą ostatnio dodanych ofert (3-5 elementów)
- Znaczek "Nowość" na pierwszej ofercie świeższej niż 24h
- Data ostatniej aktualizacji na samej górze sekcji
- Brak starych ofert na głównej (tylko ostatnie additions)

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełna oferta po tapie w kartę recent activity
- Akcja "Archiwum" lub "Ukryj" przy starocih ofertach
- Ekran szczegółów oferty po tapie

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_i.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_recent_item.dart` - element karty recent activity
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z body jako SingleChildScrollView
- Sekcja "Co nowego?" na samej górze (nagłówek + lista)
- Przycisk "Odśwież" na dole sekcji (opcjonalnie)
- Reszta ekranu pozostaje pusta lub komunikat "Brak nowych ofert"

## Fake data
- Tytuł sekcji: "Co nowego?" (niebieskie subtło)
- Przedmiot 1: "Nowe buciki wielkoformatowe" (znaczek NOWOŚĆ, dodano dzisiaj)
- Przedmiot 2: "Deska do krojenia", dodano 2 dni temu (bez znaczka nowość)
- Przedmiot 3: "Zabawka edukacyjna", dodano 5 dni temu (bez znaczka nowość)
- Tekst ostatniej aktualizacji: "Aktualizowano o 14:30"

## Nawigacja
- Tap w kartę recent activity: otwarcie szczegółów oferty
- Pull-to-refresh: odświeżanie listy ofert (symulacja nowych additions)
- Ikona "nowość" pojawia się ofercie świeższej niż 24h, znika po 24h
- Back button: powrót do poprzedniego ekranu lub Home

## Główny gest i mikrointerakcje
- Tap w kartę: otwarcie szczegółów oferty z animacją wchodzenia
- Pull-to-refresh: animacja obracającego się indykatora (300ms)
- Mikrointerakcja: pojawianie się nowej oferty z animacją scale entrance (150ms), pulse znaczka "nowość" (2s cykl)
- Swipe lewo na ofercie: opcja "Archivuj" lub "Ukryj" z confirm dialogiem

## Sub-ekrany lub placeholdery
- HomeVariantIRecentSectionPlaceholder - placeholder sekcji gdy brak danych recent activity
- HomeVariantIRecentItemPlaceholder - placeholder pojedynczej karty recent activity
- HomeVariantIDetailScreen - ek szczegółów oferty
- HomeVariantIRefreshIndicator - widget indykatora odświeżania

## Sposób podpięcia do preview
- Wariant I jest wyświetlany w HomePreviewShell jako sekcja recent activity
- Przełączanie między wariantami przez HomeVariantSwitcher
- Recent items zadeklarowane jako stan wirtualny (fake data z datami), symulacja pojawiania nowych ofert

## Kryteria akceptacji
- [ ] Sekcja "Co nowego?" widoczna na samej górze ekranu
- [ ] Minimum 1 ostatnio dodana oferta wyświetlana (lub komunikat gdy brak)
- [ ] Znaczek "Nowość" na ofercie świeższej niż 24h
- [ ] Data ostatniej aktualizacji widoczna na górze sekcji
- [ ] Pull-to-refresh odświeża listę ofert
- [ ] Mikrointerakcja pojawiania się nowej oferty (scale entrance 150ms)
- [ ] Pulse znaczka "nowość" przy nowych ofertach (2s cykl)
- [ ] Swipe lewo opcja "Archivuj" z confirm dialogiem
- [ ] Tap w kartę otwiera szczegóły oferty
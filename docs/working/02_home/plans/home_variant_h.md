# Home Variant H - Favorites Priority

## Cel wariantu
Pokazać użytkownikowi ulubione przedmioty na samej górze ekranu, budując lojalność i pozwalając szybki dostęp do tego, co najważniejsze. Główna wartość to personalizacja - "to jest Twoje przestrzenie".

## Opisowa nazwa wariantu
Favorites Priority

## Dlaczego pasuje do tej apki
Zaawansowani użytkownicy mają ulubione przedmioty / dzielnice - pokazanie ich first buduje lojalność i zachęca do powrotów do aplikacji. Główna wartość to "to jest Twoje".

## Archetyp
Loyalist / Saver

## Gęstość
Niska - lista ulubionych z wyróżnieniem, minimalny szum

## Pierwszy fokus wzroku
Tekst "Twoje ulubione" + lista z ikoną serduszka

## Visual direction
Personalny, "to jest Twoje przestrzenie"

## ThemeData notes
Wyraźne ikony serduszka (wypełnione/puste), wyróżnione tło dla ulubionych, spójna kolorystyka personalna

## Paleta kolorów
- Tło główne: białe #FFFFFF
- Tło ulubionych przedmiotów: bardzo jasny różowy/brązowy #FFF0E1 (współczułowy dla "ulubionych")
- Ikona serduszka (wypełnione): różowe #FFCCD5
- Ikona serduszka (puste): szare claro #CCCCCC
- Tekst primary: ciemny brązowy #333333

## Typografia
- Tytuł "Twoje ulubienne": Inter SemiBold 16px
- Nazwa przedmiotu na liście: Inter Regular 13px
- Ikona serduszka: 20x20 dp

## Komponenty i spacing
- Sekcja "Twoje ulubione": height 80dp z nagłówkiem i listą
- Element listy ulubionych: height 48dp z padding 8px pionowo, padding horizontal 12px
- Margines między elementami listy: 4px
- Padding ekranu poziome: 16px

## Kształty, głębię i motion
- Kształt elementu ulubionego: border radius 8px (lekkie zaokrąglenie)
- Głęboka cień: elevation 1 na elementach ulubionych
- Motion: appear animation świeżych ulubionych (scale 0->1 200ms), heartbeat ikony serduszka przy dodaniu nowego

## Treatment głównego CTA
"Dodaj do ulubionych" jako interakcja na kartach (ikona serduszka). Primary CTA to oznaczenie/odznaczenie ulubienia. Może też być przycisk "Zarządzaj ulubionymi" w panelu.

## Informacje zostawione na Home
- Sekcja "Twoje ulubione" z nagłówkiem i listą przedmiotów (3-5 elementów max)
- Ikona serduszka przy każdym przedmiocie (wypełnione lub puste w zależności od statusu)
- Brak ofert obcych użytkowników jako głównego elementu

## Informacje przeniesione na sub-ekrany lub bottom sheety
- Pełna oferta po tapie w ulubioną kartę
- Akcja "Usuń z ulubionych" (tap w ikonę serduszka)
- Ekran zarządzania całą listą ulubionych w innym miejscu aplikacji

## Struktura plików
- `lib/features/home/ui/temporary_widgets/variants/home_variant_h.dart` - główny widget wariantu
- `lib/features/home/ui/temporary_widgets/variants/home_variant_favorite_item.dart` - element ulubionego przedmiotu
- `lib/features/home/ui/temporary_widgets/home_preview_shell.dart` - powłoka podglądu

## Układ ekranu
- Scaffold z body jako SingleChildScrollView
- Sekcja "Twoje ulubione" na samej górze (nagłówek + lista)
- Reszta ekranu pozostaje pusta lub komunikat "Dodaj coś do ulubionych" gdy brak ulubionych
- Brak FAB (akcja dodawania do ulubionych znajduje się na kartach ofert)

## Fake data
- Tytuł sekcji: "Twoje ulubione" (podświetlone niebiesko/lub czerwono)
- Przedmiot 1: "Ulubione buciki" (ikona serduszka wypełnione)
- Przedmiot 2: "Ulubiona zabawka" (ikona serduszka wypełnione)
- Przedmiot 3: "Planowana zabawka" (ikona serduszka puste - do dodania)
- Tekst komunikatu gdy brak ulubionych: "Dodaj coś do ulubionych by tutaj pojawić się"

## Nawigacja
- Tap w ulubiony przedmiot: otwarcie szczegółów oferty
- Tap w ikonę serduszka: przełączenie statusu ulubionego (wypełnione <-> puste) z animacją
- Swipe lewo na elemencie: opcja "Usuń z ulubionych"
- Back button: powrót do poprzedniego ekranu lub Home

## Główny gest i mikrointerakcje
- Tap w ikonę serduszka: przełączenie statusu z animacją wypełniania/pustego serduszka (scale 0->1 200ms), krótkie haptics
- Mikrointerakcja: delikatne pulsing ikony nowo dodanego ulubionego (3s cykl)
- Swipe lewo: pokazanie przycisku "Usuń" z confirm dialogiem
- Animation: usunięcie elementu z animacją swipe-out (150ms)

## Sub-ekrany lub placeholdery
- HomeVariantHFavoriteSectionPlaceholder - placeholder sekcji ulubionych gdy brak danych
- HomeVariantHFavoriteItemPlaceholder - placeholder pojedynczego elementu ulubionego
- HomeVariantHDetailScreen - ek szczegółów oferty
- HomeVariantHManageFavoritesScreen - ek zarządzania ulubionymi (opcjonalnie)

## Sposób podpięcia do preview
- Wariant H jest wyświetlany w HomePreviewShell jako ekran z sekcją ulubionych
- Przełączanie między wariantami przez HomeVariantSwitcher
- Favorite items zadeklarowane jako stan wirtualny (fake data), nie pobierane z backendu

## Kryteria akceptacji
- [ ] Sekcja "Twoje ulubione" widoczna na samej górze ekranu
- [ ] Minimum 1 ulubiony przedmiot wyświetlany (lub komunikat gdy brak)
- [ ] Ikona serduszka wyraźnie wyróżnia status (wypełnione/puste)
- [ ] Tap w ikonę serduszka przełącza status z animacją
- [ ] Mikrointerakcja pulsing dla nowych ulubionych
- [ ] Swipe lewo pokazuje przycisk "Usuń" z confirm dialogiem
- [ ] Tap w przedmiot otwiera szczegóły oferty
- [ ] Animation usunięciaelementu ze swipe (150ms)
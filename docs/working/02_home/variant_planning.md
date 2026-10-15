# Home Variants Plan

# Wariant A - Swipe Deck Decisions

| Pole | Wartość |
|---|---|
| **nazwa** | Swipe Deck Decisions |
| **dlaczego pasuje do tej apki** | Szybkie przeglądanie ofert "na jakimś takim thought"- jak decision making w 2 minuty, idealne dla zapracowanych Mam |
| **archetyp** | Explorer / Decider |
| **gęstość** | niska - jeden ogólny na ekranie |
| **główny gest** | Swipe left/right na karcie oferty |
| **pierwszy fokus wzroku** | Górna karta oferty z zdjęciem |
| **visual direction** | Dynamiczny, przygoda, "co dzisiaj znajdę?" |
| **ThemeData** | Jasne kolory, akcent orangowy/pomarańczowy dla CTA, okrągłe rogi kart |
| **CTA treatment** | "Dodaj ogłoszenie" na dole, Floating Action Button |
| **hierarchy contract** | 1. Aktualna oferta (główny fokus) 2. Akcja dodawania 3. Ostatnie/polecane |
| **anti-noise** | Brak sortowania, brak filtrów na samym ekranie - do wymiany w drugiej warstwie |
| **czego ten wariant NIE robi** | Nie wyświetla listy, nie ma paska wyszukiwania, nie grupuje po dzielnicach na ekranie głównym |

---

# Wariant B - District Carousel

| Pole | Wartość |
|---|---|
| **nazwa** | District Carousel |
| **dlaczego pasuje do tej apki** | Kluczowa cecha apki to podział na dzielnice - carousel natychmiast pokazuje które dzielnice mają coś ciekawego |
| **archetyp** | Local Explorer |
| **gęstość** | Średnia - po 3-4 distrikty z wyróżnieniami |
| **główny gest** | Swipe góra/dół lub scroll poziomy carousel |
| **pierwszy fokus wzroku** | Tytuł dzielnicy + liczba dostępnych przedmiotów |
| **visual direction** | Mapa wgląd, "która dzielnica blisko mnie?" |
| **ThemeData** | Strefa kolorystyczne per dzielnica (niebieski, zielony, pomarańczowy itd), spójna typografia |
| **CTA treatment** | "Wybierz dzielnicę" jako primary CTA na górze |
| **hierarchy contract** | 1. District carousel 2. Przykładowe oferty z dzielnicy 3. Filtracja |
| **anti-noise** | Brak gęstej listy ofert - skupienie na dostępności dzielnicy, nie na samej liście |
| **czego ten wariant NIE robi** | Nie pokazuje siatki wszystkich ofert naraz, nie wymusza wpisywania frazy wyszukiwania |

---

# Wariant C - Quick Add Flow

| Pole | Wartość |
|---|---|
| **nazwa** | Quick Add Flow |
| **dlaczego pasuje do tej apki** | Główna korzyść aplikacji to dodawanie ogłoszenia w 2 minuty - to eliminuje barierę wejścia |
| **archetyp** | Creator / Publisher |
| **gęstość** | Bardzo niska - przewodnik krok po kroku |
| **główny gest** | Tap na "+" > przewód krok po kroku |
| **pierwszy fokus wzroku** | Przycisk "+" na środku dołu |
| **visual direction** | Prosty, skupiony, bez rozpraszaczy |
| **ThemeData** | Minimalistyczny, jedno kolorowe CTA, dużo białego przestrzeni |
| **CTA treatment** | Gigantyczny "+" przycisk, "Dodaj ogłoszenie w 2 minuty" |
| **hierarchy contract** | 1. Przycisk dodawania 2. Instrukcja krok po kroku 3. Przykładowe pola |
| **anti-noise** | Brak wyświetlania istniejących ofert na ekranie głównym - czyste fokus na tworzeniu |
| **czego ten wariant NIE robi** | Nie pokazuje listy ofert, nie pozwala na przeglądanie bez dodawania |

---

# Wariant D - Nearby Grid

| Pole | Wartość |
|---|---|
| **nazwa** | Nearby Grid |
| **dlaczego pasuje do tej apki** | Użytkownik chce zobaczyć rzeczy blisko siebie - grid uporządkowany od najbliższej dzielnicy |
| **archetyp** | Browser / Shopper |
| **gęstość** | Średnia/wysoka - siatka 2x2 lub 3x3 |
| **główny gest** | Tap w karte oferty |
| **pierwszy fokus wzroku** | Lewa górna karta (najbliższa) |
| **visual direction** | Przestrzenna, "co mam w okolicy?" |
| **ThemeData** | Siatka wyraźne obramowanie, cienie, sp consistent spacing |
| **CTA treatment** | "Znajdź rzeczy blisko domu" pod siatką |
| **hierarchy contract** | 1. Siatka ofert uporządkowana od najbliższej 2. Miniatura + cena/tytuł 3. Interakcja |
| **anti-noise** | Brak długich opisów na miniaturach, żadnego tekstu handlowego na liście |
| **czego ten wariant NIE robi** | Nie sortuje alfabetycznie, nie groupings złożone - tylko odległość |

---

# Wariant E - Category First

| Pole | Wartość |
|---|---|
| **nazwa** | Category First |
| **dlaczego pasuje do tej apki** | Użytkownik wie czego szuka (ubrania, zabawka, sprzęt) - categorie jako pierwszy punkt wejścia |
| **archetyp** | Specialist / Shopper by Category |
| **gęstość** | Niska - selektor kategorii na górze |
| **główny gest** | Tap w kategorię > przekierowanie do listy |
| **pierwszy fokus wzroku** | Pasek kategorii na górze ekranu |
| **visual direction** | Organizowany, strukturowany |
| **ThemeData** | Wyróżniona aktywna kategoria, spójna kolorystyka per kategori |
| **CTA treatment** | "Wybierz kategorię" jako główna instrukcja |
| **hierarchy contract** | 1. Pasek kategorii 2. Wybrana kategoria 3. Lista ofert |
| **anti-noise** | Brak mieszania kategorii na liście - czysta segregacja |
| **czego ten wariant NIE robi** | Nie łączy wielu kategorii na jednej liście, nie pokazuje ofert z wielu kategorii jednocześnie |

---

# Wariant F - Social Feed

| Pole | Wartość |
|---|---|
| **nazwa** | Social Feed |
| **dlaczego pasuje do tej apki** | Użytkownicy są przyzwyczajeni do feedów społecznościowych - swipeable cards utrzymują ich zaangażowanie |
| **archetyp** | Engager / Browser |
| **gęstość** | Średnia - jedna karta na raz |
| **główny gest** | Swipe góra/down lub lewy/prawy |
| **pierwszy fokus wzroku** | Aktualna karta oferty z zdjęciem i krótkim opisem |
| **visual direction** | Social, dynamiczny, "co nowego?" |
| **ThemeData** | Karte zaokrąglone, lekkie cienie, spójna animacja swipe |
| **CTA treatment** | "Dodaj swoją ofertę" na końcu feed'a lub na dole |
| **hierarchy contract** | 1. Aktualna karta oferty 2. Akcja interakcji (lubij/dodaj) 3. Następna karta |
| **anti-noise** | Brak złożonych filtrów w głównym przepływie, brak długich opisów na karcie |
| **czego ten wariant NIE robi** | Nie prezentuje wszystkich ofert naraz, nie ma paska wyszukiwania na górze jako głównego elementu |

---

# Wariant G - Search Focus

| Pole | Wartość |
|---|---|
| **nazwa** | Search Focus |
| **dlaczego pasuje do tej apki** | Użytkownik wie czego szuka - wpisz frazę i szybko znajdź |
| **archetyp** | Searcher / Intended Finder |
| **gęstość** | Średnia - duży pasek wyszukiwania + przykładowe sugestie |
| **główny gest** | Tap w pasek wyszukiwania > klawiatura |
| **pierwszy fokus wzroku** | Pasek wyszukiwania na samej górze z przykładowymi frazami |
| **visual direction** | Funkcjonalny, bezpośredni |
| **ThemeData** | Pasek wyszukiwania z ikoną lupy, kontrastowy tło, czytelna czcionka |
| **CTA treatment** | "Znajdź to, czego szukasz" jako placeholder w pasku |
| **hierarchy contract** | 1. Pasek wyszukiwania 2. Sugerowane frazy 3. Wyniki (po nawigacji) |
| **anti-noise** | Brak siatki ofert na ekranie głównym - wyszukiwanie jako wejście |
| **czego ten wariant NIE robi** | Nie wyświetla losowych ofert, nie pokazuje kategorii jako głównego elementu |

---

# Wariant H - Favorites Priority

| Pole | Wartość |
|---|---|
| **nazwa** | Favorites Priority |
| **dlaczego pasuje do tej apki** | Zaawansowani użytkownicy mają ulubione przedmioty / dzielnice - pokazanie ich first buduje lojalność |
| **archetyp** | Loyalist / Saver |
| **gęstość** | Niska - lista ulubionych z wyróżnieniem |
| **główny gest** | Tap w ulubioną ofertę > detail ekran |
| **pierwszy fokus wzroku** | Tekst "Twoje ulubione" + lista z ikoną serduszka |
| **visual direction** | Personalny, "to jest Twoje przestrzenie" |
| **ThemeData** | Wyraźne ikony serduszka (wypełnione/puste), wyróżnione tło dla ulubionych |
| **CTA treatment** | "Dodaj do ulubionych" jako interakcja na kartach |
| **hierarchy contract** | 1. Sekcja "Twoje ulubione" 2. Lista przedmiotów 3. Akcja dodawania nowych ulubionych |
| **anti-noise** | Brak ofert obcych użytkowników jako głównego elementu - focus na tym co użytkownik już wybrał |
| **czego ten wariant NIE robi** | Nie pokazuje wszystkich ofert dostępnych, tylko tych oznaczonych przez użytkownika |

---

# Wariant I - Recent Activity

| Pole | Wartość |
|---|---|
| **nazwa** | Recent Activity |
| **dlaczego pasuje do tej apki** | Dzieci szybko wyrastają - nowe rzeczy pojawiają się codziennie, "co nowego" buduje powracalność |
| **archetyp** | News Follower / Trend Tracker |
| **gęstość** | Średnia - lista ostatnio dodanych |
| **główny gest** | Swipe w lewo na ofercie > opcje archiwum/usunięcie |
| **pierwszy fokus wzroku** | Tekst "Co nowego?" + data ostatniej aktualizacji |
| **visual direction** | Czasowy, dynamiczny, "co się zmieniło?" |
| **ThemeData** | Oznaczanie datą dodania, lekkie animacje przy pojawianiu się nowych |
| **CTA treatment** | "Zobacz nowe oferty" przycisk odświeżania |
| **hierarchy contract** | 1. Sekcja "Co nowe?" 2. Lista ostatnio dodanych ofert 3. Akcja odświeżania |
| **anti-noise** | Brak starych ofert na głównej - focus na świeżości |
| **czego ten wariant NIE robi** | Nie sortuje według odległości, nie kategoryzuje jako głównego widoku |

---

# Wariant J - Map View

| Pole | Wartość |
|---|---|
| **nazwa** | Map View |
| **dlaczego pasuje do tej apki** | Lokalizacja dzieli na dzielnice - mapa wizualna pokazuje gdzie rzeczy są dostępne wizualnie |
| **archetyp** | Locator / Map Browser |
| **gęstość** | Niska - mapa z punktami na niej |
| **główny gest** | Pinch zoom / tap w punkt na mapie |
| **pierwszy fokus wzroku** | Mapa Lublin z rozpropagowanymi punktami |
| **visual direction** | Przestrzenna, lokalizacyjna |
| **ThemeData** | Położenie mapy, punkty w kolorach per typ przedmiotu, legenda |
| **CTA treatment** | "Obejrzyj mapę dzielnic" jako przycisk akcji |
| **hierarchy contract** | 1. Mapa Lublin 2. Punkty ofert 3. Kliknięcie w punkt > szczegóły |
| **anti-noise** | Brak listy tekstowej jako głównego widoku - mapa jako wizualizacja |
| **czego ten wariant NIE robi** | Nie pokazuje tabelarycznej listy ofert na ekranie głównym, nie ma paska wyszukiwania jako elementu primary |

Podsumowanie - każdy wariant ma fundamentalnie inną organizację, interakcję i cel użytkownika. Wszystkie są zgodne z `IDEA.md` i motywem pandy-dzieci.
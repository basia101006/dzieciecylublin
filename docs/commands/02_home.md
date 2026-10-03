# Etap `home`

## Stan workflow

Gdy zaczynasz ten etap, przeczytaj `STATE.md` i zaktualizuj go tak, aby wskazywał:
- `Aktualny etap`: `home`
- status etapu `home`: `🟡 in-progress`

Aplikacja ma już ustalony pomysł, niszę, nazwę i podstawową konfigurację, ale wciąż kod to pusty template. Nie ma jeszcze wybranego kierunku ekranu głównego, bazowych zasad wizualnych dla aplikacji ani finalnego Home w produkcyjnym ekranie.

W tym etapie przygotujemy warianty Home, wybierzemy najlepszy kierunek UX/UI/design, zapiszemy go w `docs/DESIGN.md`, przeniesiemy finalny Home z sandboxu do aplikacji, zrobimy refactor Home i zweryfikujemy całość. Dopasowanie istniejących ekranów auth/profile template'u wykonamy w kolejnym etapie `redesign`.

Będziesz zaraz przechodził przez kolejne kroki po kolei.

# Kroki tego etapu

1. `01_home-discovery.md` - Wizja Home, główny use case, główne CTA, inspiracje i anty-inspiracje wizualne.
2. `02_home-variant-count.md` - Liczba kompletnych wariantów Home.
3. `03_home-plan.md` - Plan wariantów: układ, zachowanie, hierarchia, UX, kierunek wizualny, ruch i ograniczenie szumu.
4. `04_home-prepare.md` - Szczegółowe plany w `docs/working/02_home/plans/home_variant_<letter>.md`.
5. `05_home-build-next.md` - Budowa kolejnego kompletnego wariantu Home w obszarze roboczym.
6. `06_home-choose.md` - Test, przegląd i wybór jednego kierunku UX/UI/design.
7. `07_home-document-design.md` - Utworzenie `docs/DESIGN.md` na podstawie wybranego wariantu.
8. `08_home-clean-up.md` - Przeniesienie finalnego Home z sandboxu do aplikacji i usunięcie sandboxu wariantów.
9. `09_home-refactor.md` - Refactor finalnego Home po przeniesieniu do aplikacji.
10. `10_home-verify.md` - Weryfikacja finalnego Home, zamknięcie etapu `home` i przejście do `redesign`.

# Start

Wykonaj polecenie z pliku `docs/commands/02_home/01_home-discovery.md`.

Po kroku `01_home-discovery.md` nie przechodź sam do kolejnych kroków bez mojego polecenia.

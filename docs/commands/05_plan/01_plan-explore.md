Zapoznaj się z `IDEA.md`, `docs/DESIGN.md` oraz `lib/features/home/ui/home_screen.dart`, aby zrozumieć aktualny stan workflow, pomysł na aplikację i finalny kierunek UI.

W tej aplikacji są już bazowe ekrany template'u: Welcome/Auth/Profile/Delete Account, finalny Home oraz `docs/DESIGN.md`.

Supabase MCP działa, `config/api-keys.json` ma wartości Supabase, shared tables są przygotowane, a `delete-account` jest zweryfikowany.

Z Welcome Screen `lib/features/auth/presentation/ui/welcome_screen.dart` mogę:
- Kontynuować jako gość `anonymous` Supabase Auth.
- Albo się zalogować. 

Nie ma opcji rejestracji (i nie będzie) - do aplikacji wchodzę zawsze jako użytkownik z własnym id.

Dalej jestem przekierowywany na Home Screen, którego ekran już powinien być gotowy w samej warstwie wizualnej UI `lib/features/home/ui/home_screen.dart`, a jego styl powinien być opisany w `docs/DESIGN.md`.

Z ekranu Home Screen mogę przejść do Profile, gdzie mogę się zalogować lub zarejestrować (tak naprawdę to zmigrować istniejące konto `guest` na `registered` - nigdy w tej aplikacji nie tworzymy nowego konta od zera). Mogę tam też się wylogować, ustawić swoje imię, usunąć konto itp.

I to na razie tyle ile mamy w tej aplikacji: bazowy auth/shared setup, ekrany template'u i finalny presentation layer Home.

Rozeznaj się, zobacz jak to wszystko działa. Analyze & Explore. Ale niczego nie implementuj. Zapoznaj się tylko z projektem i to wszystko. Zrozum jak to wszystko jest powiązane, także po stronie konfiguracji Supabase, ale nie zmieniaj kodu.

Podczas eksploracji ustal szczególnie:
- które elementy finalnego Home są tylko statyczną prezentacją i muszą zostać podłączone do prawdziwych danych,
- gdzie w obecnej aplikacji jest routing/nawigacja oraz jak Home przechodzi do Profile/Auth,
- jakie istnieją już Cubity, repositories, data sources, DI i lokalizacje.

## FINISH
Poinformuj mnie o tym, czy rozumiesz istniejącą bazę kodu i zasugeruj mi napisanie `next`. Kolejny krok: `02_plan-plan.md`.

Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/05_plan/02_plan-plan.md`.

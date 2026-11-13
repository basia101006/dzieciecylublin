# Redesign Audit - Dziecięcy Lublin

## Wybrany kierunek Home

- Wariant: **A - Category Grid with Priority Tabs**
- `chosen` z manifestu: `A`
- `chosen_path`: `lib/features/home/ui/home_screen.dart`
- Finalna implementacja: `lib/features/home/ui/home_screen.dart`
- Plan wariantu: `docs/working/02_home/plans/home_variant_a.md`
- Manifest: `docs/working/02_home/variant_manifest.md`

Katalog `lib/features/home/ui/temporary_widgets/` został usunięty, więc sandbox wariantów nie blokuje etapu `redesign`.

## Streszczenie `docs/DESIGN.md`

Dokument opisuje spokojny, jednokolorowy marketplace:

- 10 kategorii jako niebieskie kafle/pille, bez nagłówka i tekstów wprowadzających.
- Platforma Sprzedażowa jest pierwsza i otwiera dialog Sprzedam / Oddam / Kupię.
- Jeden akcent: niebieski `#2196F3`; powierzchnie białe; tło treści `#F7F8FA`.
- Typografia: domyślny Roboto; etykiety kategorii 18 px / w600; tytuły sekcji 16 px / w700.
- Promienie: kafle 32, karty 16, pola wyszukiwania 28, kafle ikon 12.
- Motion: natywny ripple Material i domyślne przejścia; bez custom animacji.
- Light mode tylko; dark mode planowany jako feature Pro.
- Zakaz hardcodowania tekstów — ARB + `context.l10n`.

### Rozbieżności DESIGN.md vs obecny kod

- `DESIGN.md` wskazuje źródło `lib/features/home/ui/simple_home_screen.dart`, ale ten plik nie istnieje; faktyczna implementacja to `lib/features/home/ui/home_screen.dart`.
- Obecny Home to `Wrap` chipów (`_CategoryChip`) z blokadami Pro i badge „Wkrótce”, a nie opisany w manifeście wariant z siatką/animacjami.
- `welcome_screen.dart` wymieniony w starym audycie nie istnieje — wejście dla niezalogowanych to `login_screen.dart`.
- `temporary_widgets/` i warianty A–J są już usunięte.
- DESIGN.md nie opisuje jeszcze onboardingu ani ekranów Pro/paywall, które istnieją w kodzie.

## Ekrany do dopasowania

### Auth

- `lib/features/auth/presentation/ui/login_screen.dart`
- `lib/features/auth/presentation/ui/forgot_password_screen.dart`
- `lib/features/auth/presentation/ui/reset_password_screen.dart`
- `lib/features/auth/presentation/ui/register_screen.dart`

Brak `welcome_screen.dart`. `AppGate` pokazuje `LoginScreen`, gdy sesja jest niezalogowana.

### Profil

- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/features/profiles/presentation/ui/edit_profile_screen.dart`
- `lib/features/profiles/presentation/ui/profile_settings_screen.dart`
- `lib/features/profiles/presentation/ui/profile_help_screen.dart`
- `lib/features/profiles/presentation/ui/profile_terms_screen.dart`
- `lib/features/profiles/presentation/ui/profile_privacy_screen.dart`
- `lib/features/profiles/presentation/ui/profile_info_screen.dart`
- `lib/app/profile/presentation/ui/delete_account_confirmation_screen.dart`

### Powierzchnie upgrade / Pro / pierwszy start

- `lib/features/onboarding/presentation/ui/onboarding_screen.dart`
- `lib/app/paywall/ui/pro_purchase_placeholder_screen.dart`
- `lib/app/paywall/presentation/paywall_presenter.dart`
- `lib/app/modules/ui/module_coming_soon_screen.dart`

### Powierzchnie błędów/sesji do zachowania spójności

- `lib/app/ui/shared_users_setup_required_screen.dart`
- `_SessionErrorScreen` w `lib/app/router/app_gate.dart`

## Pliki prawdopodobnie edytowane w kolejnych krokach

- `lib/features/auth/presentation/ui/*.dart` — wspólny styl pól, przycisków i nagłówków.
- `lib/features/profiles/presentation/ui/*.dart` — karty, listy ustawień, nagłówek profilu.
- `lib/app/profile/presentation/ui/delete_account_confirmation_screen.dart` — destrukcyjny dialog.
- `lib/features/onboarding/presentation/ui/onboarding_screen.dart` — spójność z nowym stylem.
- `lib/app/paywall/ui/pro_purchase_placeholder_screen.dart` — CTA Pro.
- `lib/app/ui/shared_users_setup_required_screen.dart` — ekran blokady konfiguracji.
- `lib/app/router/app_gate.dart` — ewentualne wspólne tła/loading.
- `lib/l10n/arb/app_pl.arb`, `lib/l10n/arb/app_en.arb` — nowe teksty i semantyka.
- `docs/DESIGN.md` — aktualizacja, jeśli chcemy usunąć rozbieżności względem kodu.

## Co wymaga `docs/skills/flutter-mobile-design-skill.md`

- Jeden spójny akcent i hierarchia wizualna na auth/profile/Pro.
- Typografia i spacing zgodne ze skalą z DESIGN.md (bez custom fontu).
- Powierzchnie i promienie: kafle 32, karty 16, pola 28.
- Brak „Flutter slop”: custom kontenery zamiast domyślnych `Card` z cieniem.
- Destrukcyjne akcje (usuń konto, wyloguj) jako outline/text-red, nie pełny czerwony fill.
- Light mode; dark mode tylko jako świadoma feature Pro.

## Co wymaga `docs/skills/flutter-mobile-ux-skill.md`

- Formularze auth: `SafeArea`, scroll, dismiss keyboard, poprawne `TextField`, autofill, walidacja inline.
- Stany `initial`/`loading`/błąd inline jako `SelectableText` + `retry()`.
- Blokowanie interakcji i `loading` na przyciskach podczas zapisu/logowania.
- Czytelne komunikaty błędów i sukcesu (SnackBar tylko dla sukcesu).
- Dostępność: tooltipy, semantyka, minimalne rozmiary dotykowe.
- Spójny flow gościa: brak sesji → onboarding (raz) → Login → „Kontynuuj jako gość”.

## Ryzyka dla flow auth/profile

- Gość tworzony przez `signInAnonymously()`; „rejestracja” to upgrade tego samego `user.id` przez `auth.updateUser()`.
- „Log in to existing account” z gościa to account switch, nie merge.
- `shared_users.first_name` pozostaje źródłem danych usera; nie przenosić do auth metadata.
- RevenueCat `appUserID` = Supabase `user.id` od pierwszej sesji; nie zmieniać przy redesignie.
- Onboarding jest lokalny (v2) i pokazuje się przed sprawdzeniem sesji — nie cofać tego zachowania.
- Nie dodawać hardcodowanych tekstów; wszystkie nowe napisy do ARB.
- Nie zmieniać logiki Pro/paywall przy okazji stylowania.

## Plan commitów dla kolejnych kroków

1. `refactor: refresh redesign audit` — ten dokument.
2. `feat: redesign auth screens` — login, forgot/reset, register + wspólne komponenty.
3. `feat: redesign profile screens` — profil, edycja, ustawienia, dokumenty, delete account.
4. `feat: align onboarding and Pro surfaces` — onboarding, paywall placeholder, coming soon.
5. `chore: update design docs and state` — DESIGN.md bez rozbieżności + `STATE.md`.

## Następny krok

`docs/commands/03_redesign/02_redesign-auth-screens.md`. Nie przechodzić dalej bez `next`.

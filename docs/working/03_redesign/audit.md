# Redesign Audit - Dziecięcy Lublin

## Wybrany kierunek Home
Przeprowadzamy pełny redesign ekranu Home na nowo zmierzony na podstawie wizji użytkownika, a nie wybierając istniejący wariant z poprzedniego etapu.

## Nowa wizja DESIGN.md
Plik `docs/DESIGN.md` opisuje Home z dwoma pandami-dziećmi:
- Panda większa w niebieskim ubranku (po lewej)
- Panda mniejsza w różowym ubranku (po prawej)
- Oba trzymają kolorowe baloniki
- Wokół chmurki z kategoriami: Platforma Sprzedażowa, Opieka Zdrowotna, Nianie, Atrakcje, Zajęcia dodatkowe, Sklepy Stacjonarne, Korepetycja, Pogaduchy, Wydarzenia, Edukacja
- Słońce między chmurkami
- Ciepłe, dziecięce tło

Główny cel: Ekran startowy dla stałego użytkownika (powracającego użytkownika), nie ekranu welcome z przyciskiem logowania.

## Ekrany do dopasowania

Auth screens (szablony auth/profile muszą zostać dopasowane do nowego stylu):
- `lib/features/auth/presentation/ui/welcome_screen.dart`
- `lib/features/auth/presentation/ui/login_screen.dart`
- `lib/features/auth/presentation/ui/forgot_password_screen.dart`
- `lib/features/auth/presentation/ui/reset_password_screen.dart`
- `lib/features/auth/presentation/ui/register_screen.dart`

Profile screens:
- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/app/profile/presentation/ui/delete_account_confirmation_screen.dart`

Pozostałe powierzchnie auth/profile/upgrade w repo.

## Pliki prawdopodobnie edytowane
- `docs/DESIGN.md` - już utworzony (wizja pand i kategorii)
- `lib/features/home/ui/home_screen.dart` - główny ekran startowy (przeredeskorowany)
- `lib/features/home/ui/temporary_widgets/` - katalog ze starymi wariantami (należy go usunąć po przejściu do nowego designu)
- `lib/features/home/ui/temporary_widgets/variants/home_variant_a.dart` through `home_variant_j.dart` - stare warianty (do usunięcia)
- `lib/features/home/ui/temporary_widgets/home_variant_registry.dart` - rejestr wariantów (do zaktualizowania lub usunięcia)
- `STATE.md` - stan pracy (zaktualizowany: home -> done, redesign -> in-progress)

## Ryzyka dla flow auth/profile
- Konieczność zachowania flow logowania dla usera "jak rejestracja" - guest flow z `signInAnonymously()` w Supabase
- Przekazanie `Supabase user.id` jako `appUserID` dla RevenueCat od pierwszej sesji
- Dane usera (`firstName`) trzymanie w `shared_users`, nie w auth metadata
- Gość może kupić Pro - upgrade z anonimus do zahashowanego usera przez `auth.updateUser()`
- `Log in to existing account` z konta guest to account switch, nie merge

## Plan commitów
1. `chore: remove old home variants` - usunięcie katalogu `lib/features/home/ui/temporary_widgets/variants/`
2. `feat: redesign home screen` - przepisanie `home_screen.dart` na nowy design z pandami
3. `feat: update auth screens` - dopasowanie welcome/login/register do new designu
4. `feat: update profile screens` - dopasowanie profilu i delete account
5. `chore: update STATE.md` - finalna synchronizacja etapów

## Zasoby dodatkowe
- `docs/DESIGN.md` - pełna wizja designu
- `STATE.md` - aktualny stan pracy
- Wsparcie umiejętności: `flutter-mobile-design-skill.md`, `flutter-mobile-ux-skill.md`
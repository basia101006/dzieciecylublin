# 05 - Welcome i auth

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Dodać ekran Welcome z dwiema akcjami: logowanie do istniejącego konta oraz kontynuowanie jako gość. Usunąć z ekranu logowania przycisk gościa i link rejestracji. Rejestracja ma być dostępna tylko z profilu jako zabezpieczenie konta gościa.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 3, 4 i 8
- `docs/commands/06_build.md`
- `lib/app/router/app_gate.dart`
- `lib/features/auth/presentation/ui/login_screen.dart`
- `lib/features/auth/presentation/ui/register_screen.dart`
- `lib/features/auth/presentation/cubit/welcome_cubit.dart`
- `lib/features/auth/presentation/widgets/auth_scaffold.dart`
- `lib/features/auth/presentation/widgets/auth_form.dart`
- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `test/features/auth/presentation/cubit/welcome_cubit_test.dart`
- `test/features/auth/presentation/cubit/login_cubit_test.dart`

## Wymagany kontekst

- `AppGate` pokazuje `LoginScreen` dla `session.isUnauthenticated`.
- `LoginScreen` zawiera link do `RegisterScreen` oraz `_ContinueAsGuestButton`.
- `WelcomeCubit` i `WelcomeState` już istnieją, ale nie ma `WelcomeScreen`.
- `WelcomeCubit.continueAsGuest()` używa istniejącego `AuthRepository.continueAsGuest()`.
- `RegisterScreen` obsługuje upgrade gościa na tym samym `user.id` i po sukcesie robi `Navigator.pop(true)`.
- Profil nie ma obecnie wejścia do rejestracji.
- `secureGuestAccountTitle` i `secureGuestAccountBody` istnieją w ARB.
- Wszystkie teksty widoczne dla użytkownika są w ARB.

## Założenia

- Kroki 01-04 są wykonane i zacommitowane. Ten krok nie zależy od ich kodu, ale build jest sekwencyjny.
- Sesja niezmieniona: brak sesji prowadzi do Welcome, a gość ma `userId` od pierwszej sesji.
- Nie zmieniaj logiki `AuthRepository` ani `RegisterCubit`.

## Zależności

Kroki 01-04 wykonane. Ten krok musi poprzedzać krok 06, ponieważ `AppGate` będzie później zmieniany dla Home.

## Zakres plików

- Nowy `lib/features/auth/presentation/ui/welcome_screen.dart`
- `lib/app/router/app_gate.dart`
- `lib/features/auth/presentation/ui/login_screen.dart`
- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiana `AuthRepository`, `AuthDataSource`, `WelcomeCubit` i `RegisterCubit`.
- Usuwanie konta i zmiana hasła.
- Zmiany w Home i marketplace.
- Usuwanie tekstów o płatnym planie (krok 07).
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. WelcomeScreen

Utwórz `WelcomeScreen` jako `StatelessWidget` z `BlocProvider<WelcomeCubit>(create: (_) => getIt<WelcomeCubit>())`.

Użyj `AuthScaffold` z `appBarTitle: l10n.welcomeTitle` i w środku:

- `AuthHeader(title: l10n.welcomeTitle, body: l10n.welcomeBody)`,
- `AuthPrimaryButton` z `ValueKey('welcome-login')`, etykietą `l10n.loginButtonLabel`, który pushuje `LoginScreen`,
- `AuthSecondaryButton` z `ValueKey('welcome-guest')`, etykietą `l10n.continueAsGuestButtonLabel`, który wywołuje `WelcomeCubit.continueAsGuest()`,
- `AuthInlineError` gdy `WelcomeState.errorKey != null`,
- oba przyciski zablokowane, gdy `state.isLoading`,
- loading na przycisku gościa, gdy trwa `continueAsGuest`.

Nie dodawaj linku rejestracji na Welcome. Nie dodawaj logowania e-mailem bezpośrednio na Welcome.

### 2. AppGate

Zmień import `LoginScreen` na `WelcomeScreen` i dla `session.isUnauthenticated` zwracaj `const WelcomeScreen()`.

Nie zmieniaj logiki onboardingu, błędów sesji ani `KeyedSubtree`.

### 3. LoginScreen

- Usuń `BlocProvider<WelcomeCubit>` i import `welcome_cubit.dart`.
- Usuń link `RegisterScreen` z sekcji `if (!session.isAuthenticated)`.
- Usuń `_ContinueAsGuestButton` i jego klasę.
- Usuń nieużywane importy `register_screen.dart` i `welcome_cubit.dart`.
- Zachowaj ostrzeżenie o przełączeniu konta dla zalogowanego gościa, bo ekran może być otwarty z Welcome lub z linku w RegisterScreen.
- Zachowaj logowanie e-mailem, reset hasła i obsługę błędów inline.

### 4. Profil

W `_ProfileMenuCard` dodaj pierwszą pozycję tylko dla `isAnonymousUser`:

- ikona `Icons.verified_user_outlined`,
- etykieta `l10n.secureGuestAccountTitle`,
- `key: const ValueKey('profile-register')`,
- `onTap` pushuje `RegisterScreen`,
- `isEnabled: isEnabled`.

Dodaj import `register_screen.dart`. Nie zmieniaj widoczności logoutu dla zalogowanych użytkowników.

Aby ustawić klucz na `_ProfileMenuTile`, dodaj do jego konstruktora `super.key`. Nie dodawaj kluczy do pozostałych pozycji w tym kroku; zrobi to krok 11.

### 5. Klucze i teksty

Klucze wymagane w tym kroku:

- `welcome-login`,
- `welcome-guest`,
- `profile-register`.

Klucze logowania i rejestracji (`login-email`, `login-password`, `login-submit`, `register-email`, `register-password`, `register-submit`) dodaj w tym kroku, ponieważ ekrany są już dotykane:

- `AuthTextField` przyjmuje `Key? key` przez `super.key`; ustaw je na polach e-mail i hasło,
- `AuthPrimaryButton` ustaw `key` na przycisku submit.

Nie dodawaj nowych tekstów, jeśli istniejące klucze wystarczają. Jeśli musisz dodać tekst, dodaj go do EN i PL i uruchom `flutter gen-l10n`.

### 6. Testy

Nie zmieniasz Cubitów, więc nie ma obowiązku dodawania nowych testów Cubita. Uruchom istniejące `welcome_cubit_test.dart` i `login_cubit_test.dart`.

Jeśli dodasz logikę do `WelcomeCubit`, dodaj lub zaktualizuj testy `bloc_test`. Nie twórz testów widgetowych.

## Komendy weryfikacyjne

```powershell
flutter gen-l10n
flutter analyze
flutter test test/features/auth
```

Wyszukaj stare wejścia:

```powershell
Get-ChildItem -Recurse -File -Path lib -Include *.dart |
  Select-String -Pattern "RegisterScreen|ContinueAsGuest|continueAsGuest"
```

Dozwolone użycia `RegisterScreen` to definicja, import w profilu, link z logowania w `RegisterScreen` oraz ewentualne testy. `LoginScreen` nie może już importować `RegisterScreen` ani `WelcomeCubit`.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 05 na `DONE`,
- dopisz notatkę: `Welcome z login/guest, rejestracja tylko z profilu`.

## Commit message

```text
feat(auth): add welcome entry and move registration to profile
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/06_build-home-marketplace-scope.md`.

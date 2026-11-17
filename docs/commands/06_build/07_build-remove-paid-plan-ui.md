# 07 - Usunięcie płatnego planu z UI

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Usunąć z widocznego interfejsu wszystkie wejścia, przyciski, ekrany i teksty dotyczące płatnego planu, zakupów, przywracania zakupów i paywalla. Pozostawić kod modułu płatności uśpiony poza routingiem, bez zmiany logiki `AccountActionsCubit`.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 2, 3, 4 i 7
- `docs/commands/06_build.md`
- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/app/developer/ui/developer_screen.dart`
- `lib/app/profile/presentation/cubit/account_actions_cubit.dart`
- `lib/app/session/presentation/session_localizations.dart`
- `lib/shared/error_messages.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `lib/features/profiles/presentation/ui/profile_privacy_screen.dart`

## Wymagany kontekst

- Profil pokazuje `Buy Pro`, `Restore purchases`, banner `Protect access to Pro` i wiersz `Pro: ...`.
- Profil nasłuchuje `AccountActionsEffectOpenPaywall` i otwiera `PaywallPresenter`.
- `DeveloperScreen` jest dostępny tylko w `kDebugMode`, ale nadal pokazuje sekcję RevenueCat, diagnostykę Pro i przełącznik wymuszania Pro.
- `AccountActionsCubit` nadal posiada metody zakupowe i efekty paywalla; ten krok nie usuwa logiki Cubita, tylko odłącza ją od UI.
- W ARB są teksty o Pro, zakupach, RevenueCat i paywallu, w tym w ostrzeżeniach auth, polityce prywatności i onboardingu.

## Założenia

- Krok 06 jest wykonany i zacommitowany; Home i `AppGate` nie mają już bramki płatnych modułów.
- `AccountActionsCubit` i `PaywallPresenter` pozostają w kodzie jako nieosiągalne z UI.
- Nie usuwaj modelu sesji ani pól `isPro`; to dane techniczne, nie UI.
- Nie zmieniaj zachowania logowania, rejestracji, usuwania konta ani wylogowania.

## Zależności

Krok 06. Ten krok musi poprzedzać krok 08, ponieważ czyści ARB i profil przed kolejnymi zmianami UI.

## Zakres plików

- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/app/developer/ui/developer_screen.dart`
- `lib/shared/error_messages.dart`
- `lib/l10n/arb/app_en.arb`
- `lib/l10n/arb/app_pl.arb`
- `docs/commands/06_build.md` tylko status i notatka

Nie zmieniaj `lib/app/paywall/**` ani `AccountActionsCubit` w tym kroku.

## Poza zakresem

- Usuwanie pakietu `purchases_flutter` lub `RevenueCatConfig`.
- Usuwanie metod zakupowych z `AccountActionsCubit`.
- Zmiany w Home, feedzie, czacie i formularzach.
- Usuwanie tekstów o AI, e-mailu i odległości (kroki 08-09).
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. Profil

W `lib/features/profiles/presentation/ui/profile_screen.dart`:

- usuń import `paywall_presenter.dart`,
- usuń import `revenuecat_config.dart`,
- usuń `BlocListener<AccountActionsCubit>` z `MultiBlocListener`; zostaw tylko listener `ProfileCubit`,
- zamień `MultiBlocListener` z jednym listenerem na zwykły `BlocListener<ProfileCubit, ProfileState>`,
- usuń obsługę `pro_enabled`, `purchases_restored` i `AccountActionsEffectOpenPaywall`,
- usuń `canBuyPro`,
- usuń banner `_ProtectProBanner` i jego klasę,
- usuń przycisk `buyProButtonLabel`,
- usuń przycisk `restorePurchasesButtonLabel`,
- usuń wiersz `sessionPro` z `_ProfileSummary`,
- pozostaw `activeAccountAction` i `isInteractionLocked`, bo nadal blokują UI podczas wylogowania,
- pozostaw `AccountActionsCubit` w providerach, bo obsługuje wylogowanie i ewentualne błędy akcji.

Nie usuwaj `kDebugMode` ani wejścia do `DeveloperScreen` z profilu.

### 2. DeveloperScreen

W `lib/app/developer/ui/developer_screen.dart` usuń całą sekcję RevenueCat oraz teksty o Pro:

- usuń import `revenuecat_config.dart`,
- usuń import `account_actions_cubit.dart`,
- usuń provider `AccountActionsCubit`,
- usuń ostrzeżenia `revenueCatDisconnected*` i `revenueCatDebugMissingTestStore*`,
- usuń sekcję `revenueCatSectionTitle`,
- usuń diagnostyczne wiersze `limitAccessLabel`, `proLabel` i `_activeKeyTypeLabel`,
- usuń przełącznik `debugForceProTitle`/`debugForceProSubtitle`,
- usuń funkcję `_activeKeyTypeLabel`.

Pozostaw diagnostykę sesji (imię, userId, e-mail, nazwa, connectivity) i sekcję Supabase.

### 3. Teksty ARB

W `app_en.arb` i `app_pl.arb` usuń klucze, które po powyższych zmianach nie mają użycia:

- `upgradeToProButtonLabel`, `proActiveButtonLabel`, `homeRevenueCatKeysMissingBody`,
- `sessionPro`,
- `proEnabledSnackbar`,
- `buyProButtonLabel`, `restorePurchasesButtonLabel`, `purchasesRestoredSnackbar`,
- `proPlaceholderTitle`, `proPlaceholderBodyProfile`,
- `protectProBannerTitle`, `protectProBannerBody`,
- `revenueCatDisconnectedTitle`, `revenueCatDisconnectedBody`,
- `revenueCatDebugMissingTestStoreTitle`, `revenueCatDebugMissingTestStoreBody`,
- `proLabel`, `revenueCatSectionTitle`, `proSourceLabel`, `proSourceRevenueCat`,
- `debugForceProTitle`, `debugForceProSubtitle`,
- `errorPurchase`, `errorPurchaseRestoreFailed`, `errorPurchaseIdentityNotReady`.

Zmień teksty, które nadal są potrzebne, ale wspominają płatny plan:

- `switchAccountWarningBody`: usuń fragment o Pro; zostaw ostrzeżenie, że dane gościa nie są łączone automatycznie.
- `passwordResetGuestWarningBody`: usuń fragment o Pro; zostaw ostrzeżenie o przełączeniu konta.
- `registerLoginInsteadHint`: usuń fragment o Pro; zostaw informację o przełączeniu z konta gościa.
- `onboardingSlide3Body`: opisz marketplace, dodawanie ogłoszeń i kontakt, bez Pro i listy modułów.
- `profilePrivacySharingBody`: usuń RevenueCat, App Store i Google Play; zostaw Supabase jako dostawcę infrastruktury.

Klucz `limitAccessPro` może pozostać tylko wtedy, gdy nadal jest wymagany przez `LimitAccessState`/`SessionLocalizations`. Nie wyświetlaj go w UI. Jeśli po usunięciu wierszy w developer screen nie ma już żadnego użycia, usuń też `limitAccessPro` i odpowiednią gałąź tekstu.

### 4. Error messages

W `lib/shared/error_messages.dart` usuń mapowania `purchase_error`, `purchase_restore_failed` i `purchase_identity_not_ready` oraz heurystykę `if (message.contains('purchase'))`. Kody błędów zakupowych nie są już osiągalne z UI.

Nie usuwaj metod `AccountActionsCubit`; ich błędy pozostaną techniczne i nie będą prezentowane.

### 5. Weryfikacja braku płatnego UI

Wykonaj:

```powershell
flutter gen-l10n
flutter analyze
flutter test
```

Wyszukaj pozostałości:

```powershell
Get-ChildItem -Recurse -File -Path lib -Include *.dart |
  Select-String -Pattern "PaywallPresenter|buyPro|restorePurchases|proEnabled|purchasesRestored|protectPro|revenueCat|RevenueCat|debugForcePro|sessionPro|limitAccessPro"
```

Dozwolone są wyłącznie wystąpienia w uśpionym module `lib/app/paywall/**`, w `AccountActionsCubit` (metody i efekty techniczne), w modelu sesji oraz w DI. `profile_screen.dart`, `developer_screen.dart`, `error_messages.dart` i ARB nie mogą zawierać tekstów ani wejść do płatnego planu.

Sprawdź też:

```powershell
Get-ChildItem -Recurse -File -Path lib\l10n\arb -Include *.arb |
  Select-String -Pattern "Pro|purchase|RevenueCat|paywall|payment providers"
```

Pozostałe wystąpienia muszą być techniczne lub dotyczyć wyłącznie nieosiągalnego kodu. W tekstach widocznych dla użytkownika nie może być mowy o płatnym planie ani zakupach.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 07 na `DONE`,
- dopisz notatkę: `Płatny plan usunięty z profilu, developer tools i ARB`.

## Commit message

```text
feat(profile): remove paid plan entry points from the ui
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/08_build-remove-ai-description.md`.

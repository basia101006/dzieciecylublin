# ZADANIE: 04_redesign_verify

## CEL
Zweryfikować dopasowane ekrany auth/profile/delete, a potem zakończyć etap `redesign`.

Po tym kroku aplikacja ma mieć finalny Home oraz dopasowane ekrany auth/profile/delete:

```text
lib/features/home/ui/home_screen.dart
docs/DESIGN.md
```

## KROKI DO WYKONANIA
1. Sprawdź, czy istnieje `docs/DESIGN.md`.
2. Sprawdź, czy finalny Home nadal jest w:

```text
lib/features/home/ui/home_screen.dart
```

3. Sprawdź, czy cały sandbox wariantów nadal jest usunięty i nie istnieje:

```text
lib/features/home/ui/temporary_widgets/
```

4. Poproś mnie o uruchomienie aplikacji i przetestowanie:
   - Welcome/Login/Forgot Password/Reset Password/Register albo account upgrade,
   - Profile,
   - Delete Account,
   - czy styl auth/profile jest spójny z `docs/DESIGN.md` i finalnym Home.
   Jeśli klucze Supabase są jeszcze puste, test odbywa się na lokalnych preview data source'ach.
5. ZATRZYMAJ SIĘ i czekaj na feedback.
6. Jeśli coś nie działa, napraw problem, uruchom `flutter analyze`, wykonaj commit i poproś o ponowny test.
7. Gdy wszystko jest okej, uruchom `flutter analyze` i napraw błędy, warningi oraz info.
8. Zaktualizuj `STATE.md`: ustaw etap `redesign` jako `✅ done`, ustaw `Ostatni zakończony etap` na `redesign`, ustaw `Aktualny etap` na `supabase` i zostaw status etapu `supabase` jako `⬜ not-started`.
9. Wykonaj commit.

## FINISH
Poinformuj mnie, że etap `redesign` jest zakończony i przechodzimy do etapu `supabase`.

Zasugeruj mi otworzenie nowej konwersacji / nowej sesji / nowego chata i wklejenie polecenia:

```text
Wykonaj: docs/commands/04_supabase.md
```

Jeśli chcę kontynuować w tej samej rozmowie, niech napiszę `next`.

Jeśli napiszę `next`, dopiero wtedy zapoznaj się z plikiem `docs/commands/04_supabase.md` — nie wcześniej.

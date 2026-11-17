# 11 - Klucze czatu, powiadomień i profilu

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Dodać stabilne `ValueKey` do interakcji i kontenerów danych w czacie, powiadomieniach i profilu oraz przenieść błąd wyboru/odczytu zdjęcia w czacie z `SnackBar` do komunikatu inline.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 3, 4, 7 i 9
- `docs/commands/06_build.md`
- `lib/features/chat/presentation/ui/chat_screen.dart`
- `lib/features/chat/presentation/ui/chat_thread_screen.dart`
- `lib/features/chat/presentation/cubit/chat_thread_cubit.dart`
- `lib/app/notifications/ui/notifications_screen.dart`
- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/features/profiles/presentation/ui/profile_settings_screen.dart`
- `lib/shared/error_messages.dart`
- `test/features/chat/presentation/cubit/chat_thread_cubit_test.dart`

## Wymagany kontekst

- Czat ma listę rozmów, archiwum, wątek wiadomości, wysyłanie tekstu i zdjęć, blokowanie, zgłaszanie i usuwanie rozmowy.
- `_ConversationTile` nie ma klucza opartego na `conversation.id`.
- `_MessageBubble` nie ma klucza opartego na `message.id`.
- Composer nie ma kluczy `chat-input`, `chat-attach` ani `chat-send`.
- Błąd uploadu z `ChatThreadCubit.sendPhoto()` jest już pokazywany inline przez `sendErrorKey`.
- Błąd samego wyboru lub odczytu pliku w `_pickPhoto()` jest obecnie pokazywany przez `SnackBar`.
- Powiadomienia mają akcję „oznacz wszystkie jako przeczytane” i kafelki, ale bez stabilnych kluczy.
- Profil ma akcje edycji, menu, wylogowanie i usunięcie konta, ale bez stabilnych kluczy.
- Ustawienia mają dropdown języka i przełączniki kanałów powiadomień po kroku 09.

## Założenia

- Kroki 01-10 są wykonane i zacommitowane.
- Krok 05 dodał akcję rejestracji w profilu; ten krok tylko dodaje lub weryfikuje jej klucz `profile-register`.
- Krok 09 zmienił ustawienia powiadomień na przełączniki `inApp`/`off`; klucze mają dotyczyć aktualnych kontrolek.
- Klucze mają identyfikować dane po `id`, nie po indeksie.
- Nie zmieniaj tekstów widocznych dla użytkownika ani logiki wysyłania wiadomości poza obsługą błędu wyboru zdjęcia.
- Nie zmieniaj polityk Supabase, modeli ani migracji.

## Zależności

Krok 10. Kolejny krok 12 zakłada, że ten krok jest wykonany.

## Zakres plików

- `lib/features/chat/presentation/ui/chat_screen.dart`
- `lib/features/chat/presentation/ui/chat_thread_screen.dart`
- `lib/features/chat/presentation/cubit/chat_thread_cubit.dart`
- `lib/app/notifications/ui/notifications_screen.dart`
- `lib/features/profiles/presentation/ui/profile_screen.dart`
- `lib/features/profiles/presentation/ui/profile_settings_screen.dart`
- `test/features/chat/presentation/cubit/chat_thread_cubit_test.dart`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiany listy rozmów, strumieni wiadomości, blokowania, zgłaszania i usuwania.
- Nowe teksty ARB.
- Zmiany schematu Supabase i bucketów.
- Klucze feedu, szczegółów ogłoszenia, formularza i „Moich ogłoszeń” (krok 10).
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. Lista czatu

W `chat_screen.dart` dodaj:

- `ValueKey('chat-tab-current')` i `ValueKey('chat-tab-trash')` do `Tab`,
- `ValueKey('chat-conversation-${conversation.id}')` do korzenia `_ConversationTile`,
- `ValueKey('chat-empty-current')` i `ValueKey('chat-empty-trash')` do `_EmptyConversations`; przekaż klucz z `_ConversationList`,
- `ValueKey('chat-error')` do korzenia `_ChatError`,
- `ValueKey('chat-retry')` do przycisku retry.

Nie zmieniaj filtrowania zablokowanych użytkowników ani podziału na aktywne i archiwum.

### 2. Wątek czatu

W `chat_thread_screen.dart` dodaj:

- `ValueKey('chat-actions')` do `PopupMenuButton` w `_ThreadActions`,
- `ValueKey('chat-report-$peerId')`, `ValueKey('chat-block-$peerId')` i `ValueKey('chat-delete-${conversation.id}')` do odpowiednich `PopupMenuItem`,
- `ValueKey('chat-thread-message-${message.id}')` do korzenia `_MessageBubble`,
- `ValueKey('chat-input')` do `TextField` w composerze,
- `ValueKey('chat-attach')` do przycisku dodawania zdjęcia,
- `ValueKey('chat-send')` do przycisku wysyłania,
- `ValueKey('chat-thread-send-error')` do inline `SelectableText` z `sendErrorKey`,
- `ValueKey('chat-thread-empty')` do pustego wątku,
- `ValueKey('chat-thread-error')` do korzenia `_ThreadError`,
- `ValueKey('chat-thread-retry')` do przycisku retry.

Klucze `chat-report-*` i `chat-block-*` są dodawane tylko wtedy, gdy `peerId` nie jest pusty, tak jak obecne pozycje menu.

### 3. Błąd wyboru zdjęcia inline

W `_pickPhoto()` usuń `ScaffoldMessenger...showSnackBar(...)`. Po zalogowaniu surowego błędu przez `debugPrint` wywołaj metodę Cubita, która ustawia `sendErrorKey` na `chat_attachment_upload_failed`.

W `ChatThreadCubit` dodaj bezpieczną metodę:

```dart
void reportAttachmentFailure() {
  if (isClosed) return;
  emit(state.copyWith(sendErrorKey: 'chat_attachment_upload_failed'));
}
```

Metoda nie zmienia `isSending`, nie czyści wiadomości i może być wywołana wielokrotnie. Dzięki temu błąd pojawia się w tym samym miejscu co błąd uploadu i wysyłki, bez `SnackBar`.

Dodaj test w `chat_thread_cubit_test.dart`: wywołanie `reportAttachmentFailure()` emituje `sendErrorKey == 'chat_attachment_upload_failed'`.

Zachowaj `SnackBar` wyłącznie dla sukcesów, np. po usunięciu rozmowy lub zablokowaniu użytkownika.

### 4. Powiadomienia

W `notifications_screen.dart` dodaj:

- `ValueKey('notifications-mark-all')` do `IconButton` oznaczania wszystkich,
- `ValueKey('notifications-list')` do `ListView.separated`,
- `ValueKey('notifications-item-${notification.id}')` do korzenia `_NotificationTile`,
- `ValueKey('notifications-empty')` do `_NotificationsEmpty`,
- `ValueKey('notifications-error')` do `_NotificationsError`,
- `ValueKey('notifications-retry')` do przycisku retry.

Nie zmieniaj zachowania `markRead` ani nawigacji do czatu/szczegółów ogłoszenia.

### 5. Profil

W `profile_screen.dart` dodaj:

- `ValueKey('profile-edit')` do przycisku edycji w `_ProfileHeader`,
- `ValueKey('profile-settings')`, `profile-help`, `profile-terms`, `profile-privacy`, `profile-about` do odpowiednich `_ProfileMenuTile`,
- `ValueKey('profile-register')` do akcji rejestracji dodanej w kroku 05,
- `ValueKey('profile-logout')` do kafelka wylogowania,
- `ValueKey('profile-delete')` do przycisku usunięcia konta.

Dla `_ProfileMenuTile` dodaj `super.key` i przekazuj `ValueKey` przy tworzeniu instancji. Nie dodawaj kluczy do dekoracyjnych elementów nagłówka.

W `profile_settings_screen.dart` dodaj:

- `ValueKey('settings-language')` do dropdownu języka,
- `ValueKey('settings-channel-messages')`, `settings-channel-listings`, `settings-channel-watched`, `settings-channel-reservations` do aktualnych przełączników kanałów.

Nie zmieniaj zapisu ustawień, obsługi `isSaving` ani inline błędów.

### 6. Weryfikacja

```powershell
flutter analyze
flutter test test/features/chat test/features/notifications test/features/profiles test/app/notifications
```

Wyszukaj wymagane klucze:

```powershell
Get-ChildItem -Recurse -File -Path lib\features\chat,lib\app\notifications,lib\features\profiles -Include *.dart |
  Select-String -Pattern "chat-tab-|chat-conversation-|chat-empty-|chat-error|chat-retry|chat-actions|chat-report-|chat-block-|chat-delete-|chat-thread-message-|chat-input|chat-attach|chat-send|chat-thread-send-error|chat-thread-empty|chat-thread-error|chat-thread-retry|notifications-mark-all|notifications-list|notifications-item-|notifications-empty|notifications-error|notifications-retry|profile-edit|profile-settings|profile-help|profile-terms|profile-privacy|profile-about|profile-register|profile-logout|profile-delete|settings-language|settings-channel-"
```

Oczekiwany wynik: wszystkie klucze występują w kodzie, a lista rozmów, wiadomości i powiadomień używa `id`, nie `index`. W czacie nie ma już `SnackBar` dla błędu wyboru lub uploadu zdjęcia.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 11 na `DONE`,
- dopisz notatkę: `Klucze czatu, powiadomień i profilu; błąd zdjęcia inline`.

## Commit message

```text
feat(chat): add stable chat, notification and profile keys
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/12_build-config-release-guard.md`.

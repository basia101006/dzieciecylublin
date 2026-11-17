# 03 - Podpisane załączniki czatu

## Linki

- Plan produktu: [docs/IMPL_PLAN.md](../../IMPL_PLAN.md)
- Manifest builda: [docs/commands/06_build.md](../06_build.md)

## Cel kroku

Przestawić czat z publicznych URL-i załączników na przechowywanie ścieżki i generowanie podpisanych URL-i. Po tym kroku wiadomość w bazie zawiera ścieżkę pliku, a UI otrzymuje czasowy podpisany URL. Błąd wyboru lub uploadu zdjęcia jest pokazywany inline.

## Pliki do przeczytania

- `AGENTS.md`
- `STATE.md`
- `docs/IMPL_PLAN.md`, sekcje 6 i 7
- `docs/commands/06_build.md`
- `lib/features/chat/data/datasources/conversation_data_source.dart`
- `lib/features/chat/data/repositories/conversation_repository.dart`
- `lib/features/chat/models/chat_message_model.dart`
- `lib/features/chat/presentation/cubit/chat_thread_cubit.dart`
- `lib/features/chat/presentation/ui/chat_thread_screen.dart`
- `test/features/chat/data/repositories/conversation_repository_test.dart`
- `test/features/chat/presentation/cubit/chat_thread_cubit_test.dart`
- `supabase/migrations/0012_dzieciecylublin_chat_delete_attachments.sql`

## Wymagany kontekst

- `uploadAttachment()` obecnie zwraca publiczny URL z `getPublicUrl(path)`.
- `sendMessageToConversation()` przyjmuje `attachmentUrl` i zapisuje go w kolumnie `attachment_url`.
- `ConversationRepository._mapMessage()` przepisuje `attachment_url` bezpośrednio do modelu.
- `ChatMessageModel.attachmentUrl` jest używany przez `Image.network` w `chat_thread_screen.dart`.
- Bucket czatu jest jeszcze publiczny. Ten krok nie zmienia bucketu; robi to krok 04.
- Kolumna `messages.attachment_url` pozostaje bez zmiany nazwy, ale będzie przechowywać ścieżkę, nie URL.
- `chat_thread_screen.dart` pokazuje `sendErrorKey` inline w composerze. Błąd pickera jest obecnie pokazywany przez `SnackBar`.

## Założenia

- Krok 01 i 02 są wykonane i zacommitowane.
- Czat nie ma danych produkcyjnych, więc zmiana interpretacji `attachment_url` nie wymaga migracji danych.
- Supabase Storage obsługuje `createSignedUrl`.

## Zależności

Krok 01. Krok 04 zależy od tego kroku, ponieważ prywatny bucket wymaga podpisanych URL-i.

## Zakres plików

- `lib/features/chat/data/datasources/conversation_data_source.dart`
- `lib/features/chat/data/repositories/conversation_repository.dart`
- `lib/features/chat/presentation/cubit/chat_thread_cubit.dart`
- `lib/features/chat/presentation/ui/chat_thread_screen.dart`
- `test/features/chat/data/repositories/conversation_repository_test.dart`
- `test/features/chat/presentation/cubit/chat_thread_cubit_test.dart`
- `docs/commands/06_build.md` tylko status i notatka

## Poza zakresem

- Zmiana bucketu na prywatny i polityki Storage (krok 04).
- Sprzątanie plików przy usuwaniu konta (krok 04).
- Zmiana schematu tabeli `messages`.
- Zmiana wyglądu bąbelków wiadomości.
- Testy widgetowe.

## Szczegóły implementacyjne

### 1. Kontrakt data source

W `ConversationDataSource`:

- `uploadAttachment()` nadal zwraca `Future<String>`, ale dokumentacja i implementacja mają mówić, że jest to ścieżka w buckecie.
- Dodaj `Future<String> createSignedUrl(String path, {Duration expiresIn = const Duration(hours: 1)})`.
- `sendMessageToConversation()` zmień parametr `String attachmentUrl = ''` na `String attachmentPath = ''`.

W `SupabaseConversationDataSource.uploadAttachment()`:

- usuń `getPublicUrl(path)`,
- zwróć `path`.

W `SupabaseConversationDataSource.sendMessageToConversation()` zapisuj `'attachment_url': attachmentPath`.

W `SupabaseConversationDataSource.createSignedUrl()` użyj:

```dart
await _supabaseClient.storage
    .from(_attachmentsBucket)
    .createSignedUrl(path, expiresIn.inSeconds);
```

Loguj surowy błąd przez `debugPrint` i rethrowuj. Nie zwracaj pustego stringa przy błędzie.

W `PreviewConversationDataSource`:

- `createSignedUrl()` może zwrócić `path` (brak prawdziwego storage w preview),
- `sendMessageToConversation()` zapisuje `attachmentPath` w `attachment_url`,
- `uploadAttachment()` może nadal zwracać pusty string; nie dodawaj fikcyjnych plików.

### 2. Repozytorium i cache podpisanych URL-i

W `ConversationRepository` zmień parametr na `attachmentPath`.

W `ConversationRepositoryImpl`:

- `watchMessages()` mapuj strumień przez `asyncMap`,
- dla każdej wiadomości wywołaj `_mapMessage` asynchronicznie,
- `_mapMessage` ma jeśli `attachment_url` jest puste, ustawić `attachmentUrl: ''`,
- jeśli ścieżka jest niepusta, pobierz podpisany URL przez `_signedUrlFor(path)`.

Dodaj prywatną klasę wpisu cache, np.:

```dart
class _SignedUrlEntry {
  const _SignedUrlEntry(this.url, this.expiresAt);

  final String url;
  final DateTime expiresAt;

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
```

Zasady cache:

- klucz to ścieżka,
- URL ważny 1 godzinę; cache wygasa 5 minut wcześniej,
- przed użyciem usuń wygasłe wpisy,
- ogranicz cache do 256 wpisów; przy przekroczeniu usuń najstarszy wpis,
- nie podpisuj ponownie tej samej ścieżki, dopóki wpis jest ważny.

Nie cache'uj pustych ścieżek. Błąd podpisywania loguj i rethrowuj. Nie usuwaj `attachmentUrl` z modelu; to pole nadal oznacza URL gotowy do wyświetlenia, ale teraz jest to URL podpisany.

### 3. Cubit

W `ChatThreadCubit.sendPhoto()`:

- zmień zmienną `url` na `path`,
- przekaż `attachmentPath: path`.

Dodaj metodę:

```dart
void reportAttachmentError() {
  if (isClosed) return;
  emit(state.copyWith(sendErrorKey: 'chat_attachment_upload_failed'));
}
```

Ma być używana, gdy picker lub odczyt bajtów zawiedzie przed wywołaniem `sendPhoto`. Nie zmieniaj mapowania błędów `sendPhoto`.

### 4. UI

W `_pickPhoto()`:

- usuń `SnackBar` dla błędu pickera/odczytu,
- po sprawdzeniu `context.mounted` wywołaj `context.read<ChatThreadCubit>().reportAttachmentError()`.

Dodaj stabilne klucze:

- `ValueKey('chat-thread-message-${message.id}')` na elemencie listy lub bąbelku,
- `ValueKey('chat-input')` na `TextField`,
- `ValueKey('chat-send')` na przycisku wysyłania,
- `ValueKey('chat-attach')` na przycisku załącznika,
- `ValueKey('chat-block-$peerId')` i `ValueKey('chat-delete-${conversation.id}')` na elementach menu, jeśli da się je bezpiecznie ustawić.

Nie dodawaj kluczy do dekoracji. `Image.network` ma nadal używać `message.attachmentUrl`.

### 5. Testy

W `conversation_repository_test.dart`:

- dodaj stub `createSignedUrl`,
- sprawdź, że `uploadAttachment` zwraca ścieżkę, a nie publiczny URL,
- sprawdź, że `sendMessageToConversation` przekazuje `attachmentPath`,
- sprawdź, że `watchMessages` mapuje ścieżkę na podpisany URL,
- sprawdź, że drugie mapowanie tej samej ścieżki używa cache.

W `chat_thread_cubit_test.dart`:

- zaktualizuj mocki pod nowy parametr,
- dodaj lub zaktualizuj test `sendPhoto` tak, aby potwierdzał przekazanie ścieżki,
- dodaj test `reportAttachmentError` ustawiający `sendErrorKey`.

Jeśli inny test implementuje `ConversationDataSource`, zaktualizuj go o nową metodę. Mocktail nie wymaga generowania kodu.

## Komendy weryfikacyjne

```powershell
dart run build_runner build -d
flutter analyze
flutter test test/features/chat test/features/listings
```

Wyszukaj publiczne URL-e w czacie:

```powershell
Get-ChildItem -Recurse -File -Path lib,test -Include *.dart |
  Select-String -Pattern "getPublicUrl|attachmentUrl:|attachmentPath|createSignedUrl"
```

Poza testami i modelem nie powinno być już `getPublicUrl` dla czatu. `getPublicUrl` dla zdjęć ogłoszeń pozostaje dozwolone.

## Aktualizacja progressu

W `docs/commands/06_build.md`:

- ustaw status kroku 03 na `DONE`,
- dopisz notatkę: `czat przechowuje ścieżki, UI używa podpisanych URL-i`.

## Commit message

```text
feat(chat): resolve attachments through signed URLs
```

## Podsumowanie i następny krok

Po commicie poinformuj użytkownika, co zostało wykonane, i zaproponuj wpisanie `next`.

Kolejny krok: `docs/commands/06_build/04_build-private-chat-storage.md`.

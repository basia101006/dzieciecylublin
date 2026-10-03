# Intro

Twoim zadaniem jako agenta AI jest zrealizowanie poniższych poleceń.

CEL: Utworzenie lub uzupełnienie pliku `android/key.properties` przed konfiguracją Android signing w publikacji.

# Task

1. Sprawdź czy istnieje plik `android/key.properties`.
2. Jeżeli go nie ma, utwórz go na podstawie `android/key.example.properties`.
3. Jeżeli jest, upewnij się, że posiada wszystkie klucze z `android/key.example.properties`.

Nie czytaj, nie wyświetlaj i nie cytuj wartości `storePassword` ani `keyPassword`.

## Bezpieczeństwo sekretów
`android/key.properties` jest lokalnym plikiem z hasłami do Android signing. Jest gitignore'owany i nie wolno go commitować. Nie cytuj, nie streszczaj i nie pokazuj wartości `storePassword` ani `keyPassword` w chacie.

## FINISH
Poinformuj mnie o rezultatach. Poproś mnie, abym wymyślił i wypełnił pola `storePassword`, `keyPassword` tym samym, nowym hasłem. Powiedz mi też, żebym zapisał je gdzieś poza plikiem `android/key.properties` w bezpiecznym miejscu. Zasugeruj mi napisanie `next`. Kolejny krok: `12_publish-upload-keystore-create.md`.

Nie przechodź dalej dopóki nie napiszę `next`.
Gdy napiszę `next`, przejdź do `docs/commands/08_publish/12_publish-upload-keystore-create.md`.

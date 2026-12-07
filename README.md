# riverpod_example

Домашнее задание 18.3 из раздела «Riverpod» курса «Изучаем Flutter». На экране Material Design 2 два поля ввода. Имя сразу обновляется в AppBar, а возраст отображается под полями. Начальные значения — Mark и 12. При пустом поле возраста или некорректном вводе в состоянии сохраняется последнее допустимое значение.

`ProviderScope` хранит состояние провайдеров. `Provider` задаёт начального пользователя, а `StateNotifierProvider` предоставляет состояние `User` и его `UserNotifier`. Экран подписывается на состояние через `ref.watch()` и вызывает методы обновления через `ref.read()`. `UserNotifier` обновляет неизменяемую модель с помощью `copyWith()`.

## Запуск

```sh
flutter pub get
flutter run
```

## Проверка

```sh
dart format .
flutter analyze
flutter test
```

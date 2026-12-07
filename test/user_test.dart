import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_example/user.dart';
import 'package:riverpod_example/user_provider.dart';

void main() {
  const user = User(name: 'Mark', age: 12);

  test('copyWith preserves fields that are omitted', () {
    expect(user.copyWith().toMap(), user.toMap());
    expect(user.copyWith(name: 'Anna').toMap(), {'name': 'Anna', 'age': 12});
    expect(user.copyWith(age: 20).toMap(), {'name': 'Mark', 'age': 20});
    expect(user.toMap(), {'name': 'Mark', 'age': 12});
  });

  test('User round-trips through a map and JSON', () {
    expect(User.fromMap(user.toMap()).toMap(), user.toMap());
    expect(User.fromJson(user.toJson()).toMap(), user.toMap());
  });

  test('updateName preserves the age', () {
    final container = ProviderContainer.test();

    container.read(userProvider.notifier).updateName('Anna');

    expect(container.read(userProvider).toMap(), {'name': 'Anna', 'age': 12});
  });

  test('updateAge preserves the name', () {
    final container = ProviderContainer.test();

    container.read(userProvider.notifier).updateAge(20);

    expect(container.read(userProvider).toMap(), {'name': 'Mark', 'age': 20});
  });
}

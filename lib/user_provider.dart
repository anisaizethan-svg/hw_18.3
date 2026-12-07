import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'user.dart';

final initialUserProvider = Provider<User>((ref) {
  return const User(name: 'Mark', age: 12);
});

final userProvider = StateNotifierProvider<UserNotifier, User>((ref) {
  return UserNotifier(ref.watch(initialUserProvider));
});

class UserNotifier extends StateNotifier<User> {
  UserNotifier(super.state);

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateAge(int age) {
    state = state.copyWith(age: age);
  }
}

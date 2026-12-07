import 'dart:convert';

import 'package:flutter/foundation.dart';

@immutable
class User {
  const User({required this.name, required this.age});

  final String name;
  final int age;

  User copyWith({String? name, int? age}) {
    return User(name: name ?? this.name, age: age ?? this.age);
  }

  Map<String, dynamic> toMap() => {'name': name, 'age': age};

  factory User.fromMap(Map<String, dynamic> map) {
    return User(name: map['name'] as String, age: map['age'] as int);
  }

  String toJson() => jsonEncode(toMap());

  factory User.fromJson(String source) {
    return User.fromMap(jsonDecode(source) as Map<String, dynamic>);
  }
}

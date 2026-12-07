import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'user_provider.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late final TextEditingController _nameController;
  late final TextEditingController _ageController;

  @override
  void initState() {
    super.initState();
    final user = ref.read(userProvider);
    _nameController = TextEditingController(text: user.name);
    _ageController = TextEditingController(text: user.age.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(userProvider);

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text(user.name)),
      body: Column(
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(hintText: 'Name'),
            onChanged: (name) {
              ref.read(userProvider.notifier).updateName(name);
            },
          ),
          TextField(
            controller: _ageController,
            decoration: const InputDecoration(hintText: 'Age'),
            keyboardType: TextInputType.number,
            onChanged: (value) {
              final age = int.tryParse(value.trim(), radix: 10);
              if (age != null && age >= 0) {
                ref.read(userProvider.notifier).updateAge(age);
              }
            },
          ),
          Text(user.age.toString()),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_example/main.dart';

void main() {
  final nameField = find.byType(TextField).at(0);
  final ageField = find.byType(TextField).at(1);

  Finder title(String name) {
    return find.descendant(of: find.byType(AppBar), matching: find.text(name));
  }

  Finder displayedAge(String age) {
    return find.byWidgetPredicate(
      (widget) => widget is Text && widget.data == age,
    );
  }

  testWidgets('Editing either field updates its display immediately', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    expect(title('Mark'), findsOneWidget);
    expect(displayedAge('12'), findsOneWidget);
    expect(tester.widget<TextField>(nameField).controller!.text, 'Mark');
    expect(tester.widget<TextField>(ageField).controller!.text, '12');
    expect(
      tester.widget<TextField>(ageField).keyboardType,
      TextInputType.number,
    );

    await tester.enterText(nameField, 'Anna');
    await tester.pump();
    expect(title('Anna'), findsOneWidget);
    expect(displayedAge('12'), findsOneWidget);

    await tester.enterText(ageField, '20');
    await tester.pump();
    expect(title('Anna'), findsOneWidget);
    expect(displayedAge('20'), findsOneWidget);
  });

  testWidgets('Invalid input keeps the last valid age', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MyApp()));
    await tester.enterText(ageField, '20');
    await tester.pump();

    for (final value in ['', 'abc', '-2', '2.5', '0x10']) {
      await tester.enterText(ageField, value);
      await tester.pump();
      expect(displayedAge('20'), findsOneWidget);
      expect(title('Mark'), findsOneWidget);
    }

    await tester.enterText(ageField, '21');
    await tester.pump();
    expect(displayedAge('21'), findsOneWidget);
  });
}

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dart_test_extensions/src/widget/widget_tester.dart';

void main() {
  group('WidgetTesterX', () {
    testWidgets('pumpApp renders child inside MaterialApp', (tester) async {
      await tester.pumpApp(const Text('hello'));

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.text('hello'), findsOneWidget);
    });

    testWidgets('pumpApp applies custom theme', (tester) async {
      final theme = ThemeData(primarySwatch: Colors.red);
      await tester.pumpApp(const Text('themed'), theme: theme);

      final materialApp =
          tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme, theme);
    });

    testWidgets('pumpScaffold wraps body in Scaffold inside MaterialApp',
        (tester) async {
      await tester.pumpScaffold(const Text('body'));

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(Scaffold), findsOneWidget);
      expect(find.text('body'), findsOneWidget);
    });

    testWidgets('tapAndPump taps widget and triggers pump', (tester) async {
      var tapped = false;
      await tester.pumpApp(
        ElevatedButton(
          onPressed: () => tapped = true,
          child: const Text('tap me'),
        ),
      );

      await tester.tapAndPump(find.text('tap me'));

      expect(tapped, true);
    });

    testWidgets('tapAndSettle taps widget and settles animations',
        (tester) async {
      var tapped = false;
      await tester.pumpApp(
        ElevatedButton(
          onPressed: () => tapped = true,
          child: const Text('settle'),
        ),
      );

      await tester.tapAndSettle(find.text('settle'));

      expect(tapped, true);
    });
  });

  group('FinderExpectX', () {
    testWidgets('shouldExist passes when widget is found', (tester) async {
      await tester.pumpApp(const Text('exists'));

      find.text('exists').shouldExist();
    });

    testWidgets('shouldNotExist passes when widget is absent', (tester) async {
      await tester.pumpApp(const Text('present'));

      find.text('absent').shouldNotExist();
    });

    testWidgets('shouldFind passes with correct count', (tester) async {
      await tester.pumpApp(
        const Column(
          children: [Text('item'), Text('item'), Text('item')],
        ),
      );

      find.text('item').shouldFind(3);
    });
  });
}

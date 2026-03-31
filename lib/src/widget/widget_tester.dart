import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

extension WidgetTesterX on WidgetTester {
  Future<void> pumpApp(Widget child, {ThemeData? theme}) =>
      pumpWidget(MaterialApp(theme: theme, home: child));

  Future<void> pumpScaffold(Widget body, {ThemeData? theme}) =>
      pumpApp(Scaffold(body: body), theme: theme);

  Future<void> tapAndPump(Finder finder) async {
    await tap(finder);
    await pump();
  }

  Future<void> tapAndSettle(Finder finder) async {
    await tap(finder);
    await pumpAndSettle();
  }
}

extension FinderExpectX on Finder {
  void shouldExist() => expect(this, findsOneWidget);
  void shouldNotExist() => expect(this, findsNothing);
  void shouldFind(int count) => expect(this, findsNWidgets(count));
}

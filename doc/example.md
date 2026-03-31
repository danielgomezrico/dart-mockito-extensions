# dart_test_extensions — Usage Examples

## Installation

```yaml
dev_dependencies:
  dart_test_extensions:
    git:
      url: https://github.com/danielgomezrico/dart-test-extensions.git
```

## Imports

```dart
// Core: ChangeNotifier sugar, stream helpers, widget test helpers
import 'package:dart_test_extensions/dart_test_extensions.dart';

// Mockito PostExpectation + VerificationResult sugar
import 'package:dart_test_extensions/mockito.dart';
```

---

## ChangeNotifier / ViewModel Testing

### `capture` — Record values on each notification

```dart
// BEFORE
final states = <MyState>[];
viewModel.addListener(() => states.add(viewModel.state));
await viewModel.onLoad();
expect(states.first, isA<Loading>());
expect(states.last, isA<Loaded>());

// AFTER
final states = viewModel.capture((vm) => vm.state);
await viewModel.onLoad();
states.shouldTransition([isA<Loading>(), isA<Loaded>()]);
```

You can also access individual states:

```dart
final states = viewModel.capture((vm) => vm.state);
await viewModel.onLoad();

expect(states.length, 2);
expect(states.first, isA<Loading>());
expect(states[1], isA<Loaded>());
expect(states.last, isA<Loaded>());
```

Or assert exact values:

```dart
final states = viewModel.capture((vm) => vm.state);
await viewModel.setItems(['a', 'b']);

states.shouldEqual([Loaded(['a', 'b'])]);
```

### `count` — Count notifications

```dart
// BEFORE
var notifyCount = 0;
viewModel.addListener(() => notifyCount++);
await viewModel.onLoginPressed(email: email, password: password);
expect(notifyCount, 2);

// AFTER
final counter = viewModel.count();
await viewModel.onLoginPressed(email: email, password: password);
counter.shouldBe(2);
```

Other assertions:

```dart
counter.shouldBeAtLeast(1);
counter.reset(); // reset to 0 for next action
```

### `trackProperty` — Track a sub-property through state changes

```dart
// BEFORE
final loadingMoreStates = <bool>[];
viewModel.addListener(() {
  final state = viewModel.state;
  if (state is ConversationsLoaded) {
    loadingMoreStates.add(state.isLoadingMore);
  }
});
await viewModel.onLoadMore();
expect(loadingMoreStates, [true, false]);

// AFTER
final loadingMore = viewModel.trackProperty<ConversationsState, bool>(
  (vm) => vm.state,
  (state) => state.isLoadingMore,
  when: (state) => state is ConversationsLoaded,
);
await viewModel.onLoadMore();
expect(loadingMore, [true, false]);
```

---

## Mockito Sugar

### `thenReturnAsync` — Return a value from a Future mock

```dart
// BEFORE
when(service.fetchUser(any)).thenAnswer((_) async => user);

// AFTER
when(service.fetchUser(any)).thenReturnAsync(user);
```

### `thenThrowAsync` — Throw from a Future mock

```dart
// BEFORE
when(service.fetchUser(any)).thenAnswer((_) => Future.error(Exception('fail')));

// AFTER
when(service.fetchUser(any)).thenThrowAsync(Exception('fail'));
```

### `thenReturnAfter` — Simulate a delayed response

```dart
// BEFORE
when(service.fetchData(any)).thenAnswer((_) async {
  await Future.delayed(const Duration(milliseconds: 100));
  return data;
});

// AFTER
when(service.fetchData(any)).thenReturnAfter(
  const Duration(milliseconds: 100),
  data,
);
```

### `thenAnswerVoid` — Complete a Future<void> mock

```dart
// BEFORE
when(service.save(any)).thenAnswer((_) => Future<void>.value());

// AFTER
when(service.save(any)).thenAnswerVoid();
```

### `thenReturnNull` — Return null from a nullable Future mock

```dart
// BEFORE
when(service.findUser(any)).thenAnswer((_) async => null);

// AFTER
when(service.findUser(any)).thenReturnNull();
```

### `thenEmpty` — Return an empty Stream

```dart
// BEFORE
when(service.updates()).thenAnswer((_) => Stream<Update>.empty());

// AFTER
when(service.updates()).thenEmpty();
```

### `thenEmit` — Emit a list of values from a Stream mock

```dart
// BEFORE
when(service.updates()).thenAnswer((_) => Stream.fromIterable([a, b, c]));

// AFTER
when(service.updates()).thenEmit([a, b, c]);
```

### `thenEmitSingle` — Emit a single value

```dart
// BEFORE
when(service.updates()).thenAnswer((_) => Stream.value(update));

// AFTER
when(service.updates()).thenEmitSingle(update);
```

### `thenEmitError` — Emit an error from a Stream mock

```dart
// BEFORE
when(service.updates()).thenAnswer((_) => Stream.error(Exception('fail')));

// AFTER
when(service.updates()).thenEmitError(Exception('fail'));
```

### `capturedAs` — Type-safe captured argument

```dart
// BEFORE
final captured = verify(router.pushTo(captureAny)).captured.single as MyRoute;
expect(captured.id, '123');

// AFTER
final route = verify(router.pushTo(captureAny)).capturedAs<MyRoute>();
expect(route.id, '123');
```

### `allCapturedAs` — Type-safe list of captured arguments

```dart
// BEFORE
final captured = verify(logger.log(captureAny)).captured.cast<String>();

// AFTER
final logs = verify(logger.log(captureAny)).allCapturedAs<String>();
expect(logs, ['start', 'end']);
```

---

## Stream Helpers

### `emitAndSettle` — Add value to StreamController and wait for microtask drain

```dart
// BEFORE
playbackController.add(PlaybackState.playing);
await Future<void>.delayed(Duration.zero);

// AFTER
await playbackController.emitAndSettle(PlaybackState.playing);
```

### `collectDuring` — Collect all stream events during an action

```dart
// BEFORE
final emitted = <MyEffect>[];
final sub = viewModel.effects.listen(emitted.add);
await viewModel.onSave();
await Future<void>.delayed(Duration.zero);
await sub.cancel();
expect(emitted, [MyEffect.saved]);

// AFTER
final effects = await viewModel.effects.collectDuring(() async {
  await viewModel.onSave();
});
expect(effects, [MyEffect.saved]);
```

---

## Widget Test Helpers

### `pumpApp` — Pump widget wrapped in MaterialApp

```dart
// BEFORE
await tester.pumpWidget(
  MaterialApp(
    theme: myTheme,
    home: const MyWidget(),
  ),
);

// AFTER
await tester.pumpApp(const MyWidget(), theme: myTheme);
```

### `pumpScaffold` — Pump widget wrapped in MaterialApp + Scaffold

```dart
// BEFORE
await tester.pumpWidget(
  MaterialApp(
    theme: myTheme,
    home: const Scaffold(body: MyWidget()),
  ),
);

// AFTER
await tester.pumpScaffold(const MyWidget(), theme: myTheme);
```

### `tapAndPump` — Tap a widget and pump once

```dart
// BEFORE
await tester.tap(find.byType(ElevatedButton));
await tester.pump();

// AFTER
await tester.tapAndPump(find.byType(ElevatedButton));
```

### `tapAndSettle` — Tap a widget and settle all animations

```dart
// BEFORE
await tester.tap(find.byType(ElevatedButton));
await tester.pumpAndSettle();

// AFTER
await tester.tapAndSettle(find.byType(ElevatedButton));
```

### `shouldExist` — Assert exactly one widget found

```dart
// BEFORE
expect(find.text('Hello'), findsOneWidget);

// AFTER
find.text('Hello').shouldExist();
```

### `shouldNotExist` — Assert no widgets found

```dart
// BEFORE
expect(find.text('Error'), findsNothing);

// AFTER
find.text('Error').shouldNotExist();
```

### `shouldFind` — Assert N widgets found

```dart
// BEFORE
expect(find.byType(ListTile), findsNWidgets(3));

// AFTER
find.byType(ListTile).shouldFind(3);
```

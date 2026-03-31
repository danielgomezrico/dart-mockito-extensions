import 'dart:async';

extension StreamControllerTestX<T> on StreamController<T> {
  /// Add value and wait for microtask queue to drain.
  Future<void> emitAndSettle(T value) async {
    add(value);
    await Future<void>.delayed(Duration.zero);
  }
}

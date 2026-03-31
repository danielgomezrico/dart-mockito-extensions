import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

class StateRecorder<S> {
  final List<S> states = [];

  void add(S state) => states.add(state);

  /// Assert state types in order using matchers (`isA<Loading>()`, `isA<Loaded>()`).
  void shouldTransition(List<Matcher> matchers) {
    expect(states.length, matchers.length,
        reason:
            'Expected ${matchers.length} states, got ${states.length}: $states');
    for (var i = 0; i < matchers.length; i++) {
      expect(states[i], matchers[i], reason: 'State[$i] mismatch');
    }
  }

  /// Assert exact state values.
  void shouldEqual(List<S> expected) {
    expect(states, expected);
  }

  S get first => states.first;
  S get last => states.last;
  int get length => states.length;
  S operator [](int i) => states[i];
  bool get isEmpty => states.isEmpty;
  bool get isNotEmpty => states.isNotEmpty;
}

extension ChangeNotifierCaptureX<T extends ChangeNotifier> on T {
  /// Capture states via selector. Example:
  /// ```dart
  /// final states = viewModel.capture((vm) => vm.state);
  /// ```
  StateRecorder<S> capture<S>(S Function(T) selector) {
    final recorder = StateRecorder<S>();
    addListener(() => recorder.add(selector(this)));
    return recorder;
  }
}

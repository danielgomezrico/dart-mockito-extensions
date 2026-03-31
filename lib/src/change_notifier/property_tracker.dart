import 'package:flutter/foundation.dart';

extension ChangeNotifierTrackX<T extends ChangeNotifier> on T {
  /// Track a sub-property through state changes.
  /// Example:
  /// ```dart
  /// viewModel.trackProperty(
  ///   (vm) => vm.state,
  ///   (s) => s.data,
  ///   when: (s) => s is Loaded,
  /// );
  /// ```
  List<P> trackProperty<S, P>(
    S Function(T) stateSelector,
    P Function(S) propertySelector, {
    bool Function(S)? when,
  }) {
    final values = <P>[];
    addListener(() {
      final state = stateSelector(this);
      if (when == null || when(state)) {
        values.add(propertySelector(state));
      }
    });
    return values;
  }
}

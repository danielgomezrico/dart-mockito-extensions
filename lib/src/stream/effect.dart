import 'dart:async';

extension EffectStreamTestX<E> on Stream<E> {
  /// Collect all events emitted during [action], then cancel subscription.
  Future<List<E>> collectDuring(Future<void> Function() action) async {
    final effects = <E>[];
    final sub = listen(effects.add);
    await action();
    await Future<void>.delayed(Duration.zero);
    await sub.cancel();
    return effects;
  }
}

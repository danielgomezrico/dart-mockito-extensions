import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';

class NotificationCounter {
  int _count = 0;
  int get value => _count;

  void increment() => _count++;

  void shouldBe(int expected) => expect(_count, expected,
      reason: 'Expected $expected notifications, got $_count');

  void shouldBeAtLeast(int min) => expect(_count, greaterThanOrEqualTo(min));

  void reset() => _count = 0;
}

extension ChangeNotifierCountX on ChangeNotifier {
  NotificationCounter count() {
    final counter = NotificationCounter();
    addListener(counter.increment);
    return counter;
  }
}

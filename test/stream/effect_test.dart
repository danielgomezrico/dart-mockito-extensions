import 'dart:async';

import 'package:dart_test_extensions/src/stream/effect.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EffectStreamTestX', () {
    test('collectDuring collects events emitted during action', () async {
      final controller = StreamController<String>.broadcast();

      final collected = await controller.stream.collectDuring(() async {
        controller.add('effect1');
        controller.add('effect2');
      });

      expect(collected, ['effect1', 'effect2']);
      await controller.close();
    });

    test('collectDuring returns empty list when no events emitted', () async {
      final controller = StreamController<String>.broadcast();

      final collected = await controller.stream.collectDuring(() async {});

      expect(collected, isEmpty);
      await controller.close();
    });

  });
}

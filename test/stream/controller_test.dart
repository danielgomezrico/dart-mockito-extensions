import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:dart_test_extensions/src/stream/controller.dart';

void main() {
  group('StreamControllerTestX', () {
    test('emitAndSettle adds value and listener receives it', () async {
      final controller = StreamController<int>.broadcast();
      final received = <int>[];
      controller.stream.listen(received.add);

      await controller.emitAndSettle(42);

      expect(received, [42]);
      await controller.close();
    });

    test('multiple sequential emitAndSettle calls deliver in order', () async {
      final controller = StreamController<String>.broadcast();
      final received = <String>[];
      controller.stream.listen(received.add);

      await controller.emitAndSettle('a');
      await controller.emitAndSettle('b');
      await controller.emitAndSettle('c');

      expect(received, ['a', 'b', 'c']);
      await controller.close();
    });
  });
}

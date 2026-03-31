import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:dart_test_extensions/src/mockito/verification.dart';

import '../src/helpers/test_mock.dart';

void main() {
  late MockTestService service;

  setUp(() {
    service = MockTestService();
  });

  group('VerificationResultX', () {
    test('capturedAs returns correctly typed single argument', () async {
      when(service.processWithArg(any)).thenAnswer((_) async => 'ok');

      await service.processWithArg('hello');

      final captured = verify(service.processWithArg(captureAny)).capturedAs<String>();
      expect(captured, 'hello');
    });

    test('allCapturedAs returns all captured arguments typed', () async {
      when(service.processWithArg(any)).thenAnswer((_) async => 'ok');

      await service.processWithArg('first');
      await service.processWithArg('second');

      final all = verify(service.processWithArg(captureAny))
          .allCapturedAs<String>();
      expect(all, ['first', 'second']);
    });
  });
}

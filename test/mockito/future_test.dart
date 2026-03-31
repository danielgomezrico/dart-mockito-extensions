import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:dart_test_extensions/src/mockito/future.dart';

import '../src/helpers/test_mock.dart';

void main() {
  late MockTestService service;

  setUp(() {
    service = MockTestService();
  });

  group('PostExpectationFutureX', () {
    test('thenReturnAsync returns the value', () async {
      when(service.fetchData('1')).thenReturnAsync('result');

      final result = await service.fetchData('1');
      expect(result, 'result');
    });

    test('thenThrowAsync throws the error', () async {
      when(service.fetchData('1')).thenThrowAsync(Exception('boom'));

      expect(
        () => service.fetchData('1'),
        throwsA(isA<Exception>()),
      );
    });

    test('thenReturnAfter delays before returning', () async {
      when(service.fetchData('1'))
          .thenReturnAfter(const Duration(milliseconds: 50), 'delayed');

      final stopwatch = Stopwatch()..start();
      final result = await service.fetchData('1');
      stopwatch.stop();

      expect(result, 'delayed');
      expect(stopwatch.elapsedMilliseconds, greaterThanOrEqualTo(40));
    });
  });

  group('PostExpectationFutureVoidX', () {
    test('thenAnswerVoid completes successfully', () async {
      when(service.saveData('data')).thenAnswerVoid();

      await service.saveData('data');
      verify(service.saveData('data')).called(1);
    });
  });

  group('PostExpectationFutureNullableX', () {
    test('thenReturnNull returns null', () async {
      when(service.findValue('key')).thenReturnNull();

      final result = await service.findValue('key');
      expect(result, isNull);
    });
  });
}

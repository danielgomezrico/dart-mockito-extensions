import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:dart_test_extensions/src/mockito/stream.dart';

import '../src/helpers/test_mock.dart';

void main() {
  late MockTestService service;

  setUp(() {
    service = MockTestService();
  });

  group('PostExpectationStreamX', () {
    test('thenEmpty emits nothing', () async {
      when(service.watchData('1')).thenEmpty();

      final events = await service.watchData('1').toList();
      expect(events, isEmpty);
    });

    test('thenEmit emits values in order', () async {
      when(service.watchData('1')).thenEmit(['a', 'b', 'c']);

      final events = await service.watchData('1').toList();
      expect(events, ['a', 'b', 'c']);
    });

    test('thenEmitSingle emits one value', () async {
      when(service.watchData('1')).thenEmitSingle('only');

      final events = await service.watchData('1').toList();
      expect(events, ['only']);
    });

    test('thenEmitError emits an error', () async {
      when(service.watchData('1')).thenEmitError(Exception('stream error'));

      expect(
        service.watchData('1').first,
        throwsA(isA<Exception>()),
      );
    });
  });
}

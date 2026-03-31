import 'package:mockito/mockito.dart';

extension PostExpectationStreamX<T> on PostExpectation<Stream<T>> {
  void thenEmpty() => thenAnswer((_) => Stream<T>.empty());
  void thenEmit(List<T> values) => thenAnswer((_) => Stream.fromIterable(values));
  void thenEmitSingle(T value) => thenAnswer((_) => Stream.value(value));
  void thenEmitError(Object error) => thenAnswer((_) => Stream.error(error));
}

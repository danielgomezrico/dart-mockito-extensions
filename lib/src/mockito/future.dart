import 'package:mockito/mockito.dart';

extension PostExpectationFutureX<T> on PostExpectation<Future<T>> {
  void thenReturnAsync(T value) => thenAnswer((_) async => value);
  void thenThrowAsync(Object error) => thenAnswer((_) => Future.error(error));
  void thenReturnAfter(Duration delay, T value) =>
      thenAnswer((_) => Future.delayed(delay, () => value));
}

extension PostExpectationFutureVoidX on PostExpectation<Future<void>> {
  void thenAnswerVoid() => thenAnswer((_) => Future<void>.value());
}

extension PostExpectationFutureNullableX<T> on PostExpectation<Future<T?>> {
  void thenReturnNull() => thenAnswer((_) async => null);
}

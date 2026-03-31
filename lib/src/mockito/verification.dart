import 'package:mockito/mockito.dart';

extension VerificationResultX on VerificationResult {
  /// Cast single captured argument.
  /// Replaces: `verify(...).captured.single as MyType`
  T capturedAs<T>() => captured.single as T;

  /// Cast all captured arguments.
  /// Replaces: `verify(...).captured.cast<MyType>()`
  List<T> allCapturedAs<T>() => captured.cast<T>();
}

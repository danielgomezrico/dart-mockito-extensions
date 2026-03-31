import 'package:flutter/foundation.dart';

sealed class TestState {}

class TestLoading extends TestState {}

class TestLoaded extends TestState {
  final String data;
  TestLoaded(this.data);
}

class TestError extends TestState {
  final String message;
  TestError(this.message);
}

class TestViewModel extends ChangeNotifier {
  TestState _state = TestLoading();
  TestState get state => _state;

  void setState(TestState s) {
    _state = s;
    notifyListeners();
  }
}

import 'package:flutter_test/flutter_test.dart';
import 'package:dart_test_extensions/src/change_notifier/property_tracker.dart';

import '../src/helpers/test_view_model.dart';

void main() {
  late TestViewModel viewModel;

  setUp(() {
    viewModel = TestViewModel();
  });

  group('trackProperty', () {
    test('tracks data property from TestLoaded states only', () {
      final dataValues = viewModel.trackProperty<TestState, String>(
        (vm) => vm.state,
        (s) => (s as TestLoaded).data,
        when: (s) => s is TestLoaded,
      );

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoaded('first'));
      viewModel.setState(TestError('fail'));
      viewModel.setState(TestLoaded('second'));

      expect(dataValues, ['first', 'second']);
    });

    test('tracks all states when no filter applied', () {
      final stateTypes = viewModel.trackProperty<TestState, Type>(
        (vm) => vm.state,
        (s) => s.runtimeType,
      );

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoaded('x'));
      viewModel.setState(TestError('e'));

      expect(stateTypes, [TestLoading, TestLoaded, TestError]);
    });

    test('collects nothing when filter never matches', () {
      final dataValues = viewModel.trackProperty<TestState, String>(
        (vm) => vm.state,
        (s) => (s as TestLoaded).data,
        when: (s) => s is TestLoaded,
      );

      viewModel.setState(TestLoading());
      viewModel.setState(TestError('fail'));

      expect(dataValues, isEmpty);
    });
  });
}

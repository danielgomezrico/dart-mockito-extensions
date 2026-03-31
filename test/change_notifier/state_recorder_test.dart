import 'package:flutter_test/flutter_test.dart';
import 'package:dart_test_extensions/src/change_notifier/state_recorder.dart';

import '../src/helpers/test_view_model.dart';

void main() {
  late TestViewModel viewModel;

  setUp(() {
    viewModel = TestViewModel();
  });

  group('capture', () {
    test('records state transitions via selector', () {
      final states = viewModel.capture((vm) => vm.state);

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoaded('hello'));
      viewModel.setState(TestError('oops'));

      expect(states.length, 3);
      expect(states[0], isA<TestLoading>());
      expect(states[1], isA<TestLoaded>());
      expect(states[2], isA<TestError>());
    });

    test('records nothing when no notifications fire', () {
      final states = viewModel.capture((vm) => vm.state);
      expect(states.isEmpty, true);
    });
  });

  group('StateRecorder', () {
    test('shouldTransition passes with correct matchers', () {
      final states = viewModel.capture((vm) => vm.state);

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoaded('data'));

      states.shouldTransition([isA<TestLoading>(), isA<TestLoaded>()]);
    });

    test('shouldEqual passes with matching state list', () {
      final recorder = StateRecorder<int>();
      recorder.add(1);
      recorder.add(2);
      recorder.add(3);

      recorder.shouldEqual([1, 2, 3]);
    });

    test('first and last accessors work', () {
      final states = viewModel.capture((vm) => vm.state);

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoaded('data'));

      expect(states.first, isA<TestLoading>());
      expect(states.last, isA<TestLoaded>());
    });

    test('index operator works', () {
      final states = viewModel.capture((vm) => vm.state);

      viewModel.setState(TestLoaded('a'));
      viewModel.setState(TestLoaded('b'));

      final loaded = states[1] as TestLoaded;
      expect(loaded.data, 'b');
    });

    test('isNotEmpty returns true when states recorded', () {
      final states = viewModel.capture((vm) => vm.state);
      viewModel.setState(TestLoading());
      expect(states.isNotEmpty, true);
    });
  });
}

import 'package:flutter_test/flutter_test.dart';
import 'package:dart_test_extensions/src/change_notifier/notification_counter.dart';

import '../src/helpers/test_view_model.dart';

void main() {
  late TestViewModel viewModel;

  setUp(() {
    viewModel = TestViewModel();
  });

  group('count', () {
    test('counts match notifyListeners calls', () {
      final counter = viewModel.count();

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoading());
      viewModel.setState(TestLoading());

      expect(counter.value, 3);
    });

    test('shouldBe passes with correct count', () {
      final counter = viewModel.count();

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoading());

      counter.shouldBe(2);
    });

    test('shouldBeAtLeast passes when count is sufficient', () {
      final counter = viewModel.count();

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoading());
      viewModel.setState(TestLoading());

      counter.shouldBeAtLeast(2);
      counter.shouldBeAtLeast(3);
    });

    test('reset sets count to zero', () {
      final counter = viewModel.count();

      viewModel.setState(TestLoading());
      viewModel.setState(TestLoading());
      expect(counter.value, 2);

      counter.reset();
      expect(counter.value, 0);

      viewModel.setState(TestLoading());
      expect(counter.value, 1);
    });

    test('starts at zero with no notifications', () {
      final counter = viewModel.count();
      counter.shouldBe(0);
    });
  });
}

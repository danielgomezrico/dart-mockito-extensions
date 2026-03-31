import 'package:mockito/annotations.dart';

import 'test_service.dart';

@GenerateNiceMocks([MockSpec<TestService>()])
export 'test_mock.mocks.dart';

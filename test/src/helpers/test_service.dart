abstract class TestService {
  Future<String> fetchData(String id);
  Future<void> saveData(String data);
  Future<int?> findValue(String key);
  Stream<String> watchData(String id);
  Future<String> processWithArg(String arg);
}

abstract class CountService {
  Future<int> increment({required int count});
  Future<int> decrement({required int count});
}

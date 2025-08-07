import 'package:bloc_boilerplate/domain/services/count_service.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CountService)
class CountRepository implements CountService {
  @override
  Future<int> decrement({required int count}) async {
    return count - 1;
  }

  @override
  Future<int> increment({required int count}) async {
    return count + 1;
  }
}

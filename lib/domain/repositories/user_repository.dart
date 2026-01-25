import '../../core/utils/result.dart';
import '../entities/user.dart';

abstract class UserRepository {
  Future<Result<List<User>>> getUsers({
    int page = 1,
    int perPage = 10,
    String? search,
  });

  Future<Result<User>> getUser(String id);
  Future<Result<User>> createUser({
    required String name,
    required String email,
    required String password,
  });
  Future<Result<User>> updateUser(String id, Map<String, dynamic> userData);
  Future<Result<void>> deleteUser(String id);
}

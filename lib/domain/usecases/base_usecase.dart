import '../../core/utils/result.dart';

abstract class UseCase<T, Params> {
  Future<Result<T>> call(Params params);
}

abstract class UseCaseNoParams<T> {
  Future<Result<T>> call();
}

class NoParams {
  const NoParams();
}

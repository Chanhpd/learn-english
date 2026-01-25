import 'package:equatable/equatable.dart';
import '../../core/utils/result.dart';
import '../../utils/logger.dart';
import '../entities/user.dart';
import '../repositories/user_repository.dart';
import 'base_usecase.dart';

class GetUsersUseCase implements UseCase<List<User>, GetUsersParams> {
  final UserRepository repository;

  GetUsersUseCase(this.repository);

  @override
  Future<Result<List<User>>> call(GetUsersParams params) async {
    logger.useCase(
      'GetUsersUseCase: page=${params.page}, perPage=${params.perPage}, search=${params.search}',
    );

    final result = await repository.getUsers(
      page: params.page,
      perPage: params.perPage,
      search: params.search,
    );

    result.when(
      onSuccess:
          (users) => logger.useCase(
            'GetUsersUseCase: Successfully returned ${users.length} users',
          ),
      onFailure:
          (failure) => logger.useCase(
            'GetUsersUseCase: Failed with ${failure.runtimeType}: ${failure.message}',
          ),
    );

    return result;
  }
}

class GetUsersParams extends Equatable {
  final int page;
  final int perPage;
  final String? search;

  const GetUsersParams({this.page = 1, this.perPage = 10, this.search});

  @override
  List<Object?> get props => [page, perPage, search];
}

class GetUserUseCase implements UseCase<User, GetUserParams> {
  final UserRepository repository;

  GetUserUseCase(this.repository);

  @override
  Future<Result<User>> call(GetUserParams params) async {
    logger.useCase('GetUserUseCase: id=${params.id}');

    final result = await repository.getUser(params.id);

    result.when(
      onSuccess:
          (user) => logger.useCase(
            'GetUserUseCase: Successfully returned user ${user.name}',
          ),
      onFailure:
          (failure) => logger.useCase(
            'GetUserUseCase: Failed with ${failure.runtimeType}: ${failure.message}',
          ),
    );

    return result;
  }
}

class GetUserParams extends Equatable {
  final String id;

  const GetUserParams({required this.id});

  @override
  List<Object> get props => [id];
}

class CreateUserUseCase implements UseCase<User, CreateUserParams> {
  final UserRepository repository;

  CreateUserUseCase(this.repository);

  @override
  Future<Result<User>> call(CreateUserParams params) async {
    logger.useCase(
      'CreateUserUseCase: name=${params.name}, email=${params.email}',
    );

    final result = await repository.createUser(
      name: params.name,
      email: params.email,
      password: params.password,
    );

    result.when(
      onSuccess:
          (user) => logger.useCase(
            'CreateUserUseCase: Successfully created user ${user.name} (${user.id})',
          ),
      onFailure:
          (failure) => logger.useCase(
            'CreateUserUseCase: Failed with ${failure.runtimeType}: ${failure.message}',
          ),
    );

    return result;
  }
}

class CreateUserParams extends Equatable {
  final String name;
  final String email;
  final String password;

  const CreateUserParams({
    required this.name,
    required this.email,
    required this.password,
  });

  @override
  List<Object> get props => [name, email, password];
}

class UpdateUserUseCase implements UseCase<User, UpdateUserParams> {
  final UserRepository repository;

  UpdateUserUseCase(this.repository);

  @override
  Future<Result<User>> call(UpdateUserParams params) async {
    logger.useCase(
      'UpdateUserUseCase: id=${params.id}, userData=${params.userData}',
    );

    final result = await repository.updateUser(params.id, params.userData);

    result.when(
      onSuccess:
          (user) => logger.useCase(
            'UpdateUserUseCase: Successfully updated user ${user.name}',
          ),
      onFailure:
          (failure) => logger.useCase(
            'UpdateUserUseCase: Failed with ${failure.runtimeType}: ${failure.message}',
          ),
    );

    return result;
  }
}

class UpdateUserParams extends Equatable {
  final String id;
  final Map<String, dynamic> userData;

  const UpdateUserParams({required this.id, required this.userData});

  @override
  List<Object> get props => [id, userData];
}

class DeleteUserUseCase implements UseCase<void, DeleteUserParams> {
  final UserRepository repository;

  DeleteUserUseCase(this.repository);

  @override
  Future<Result<void>> call(DeleteUserParams params) async {
    logger.useCase('DeleteUserUseCase: id=${params.id}');

    final result = await repository.deleteUser(params.id);

    result.when(
      onSuccess:
          (_) => logger.useCase(
            'DeleteUserUseCase: Successfully deleted user ${params.id}',
          ),
      onFailure:
          (failure) => logger.useCase(
            'DeleteUserUseCase: Failed with ${failure.runtimeType}: ${failure.message}',
          ),
    );

    return result;
  }
}

class DeleteUserParams extends Equatable {
  final String id;

  const DeleteUserParams({required this.id});

  @override
  List<Object> get props => [id];
}

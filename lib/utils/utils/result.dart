import 'package:equatable/equatable.dart';

import '../../core/error/failures.dart';


abstract class Result<T> extends Equatable {
  const Result();

  bool get isSuccess => this is Success<T>;

  bool get isFailure => this is Failed<T>;

  T? get data => isSuccess ? (this as Success<T>).data : null;

  Failure? get failure => isFailure ? (this as Failed<T>).failure : null;

  /// Executes [onSuccess] if result is success, [onFailure] if failed
  R when<R>({
    required R Function(T data) onSuccess,
    required R Function(Failure failure) onFailure,
  }) {
    if (isSuccess) {
      return onSuccess((this as Success<T>).data);
    } else {
      return onFailure((this as Failed<T>).failure);
    }
  }

  /// Executes [onSuccess] if result is success, returns null if failed
  R? whenSuccess<R>(R Function(T data) onSuccess) {
    if (isSuccess) {
      return onSuccess((this as Success<T>).data);
    }
    return null;
  }

  /// Executes [onFailure] if result is failed, returns null if success
  R? whenFailure<R>(R Function(Failure failure) onFailure) {
    if (isFailure) {
      return onFailure((this as Failed<T>).failure);
    }
    return null;
  }

  /// Maps the success data to a new type
  Result<R> map<R>(R Function(T data) mapper) {
    if (isSuccess) {
      try {
        return Success(mapper((this as Success<T>).data));
      } catch (e) {
        return Failed(UnknownFailure(message: e.toString()));
      }
    } else {
      return Failed((this as Failed<T>).failure);
    }
  }

  Result<T> mapFailure(Failure Function(Failure failure) mapper) {
    if (isFailure) {
      return Failed(mapper((this as Failed<T>).failure));
    } else {
      return this;
    }
  }

  Result<R> flatMap<R>(Result<R> Function(T data) mapper) {
    if (isSuccess) {
      return mapper((this as Success<T>).data);
    } else {
      return Failed((this as Failed<T>).failure);
    }
  }
}

class Success<T> extends Result<T> {
  const Success(this.data);

  @override
  final T data;

  @override
  List<Object?> get props => [data];

  @override
  String toString() => 'Success(data: $data)';
}

class Failed<T> extends Result<T> {
  const Failed(this.failure);

  @override
  final Failure failure;

  @override
  List<Object?> get props => [failure];

  @override
  String toString() => 'Failed(failure: $failure)';
}

extension ResultExtension<T> on T {
  Result<T> toSuccess() => Success(this);
}

extension FailureExtension on Failure {
  Result<T> toFailed<T>() => Failed<T>(this);
}

class ResultUtils {
  /// Combines multiple results into a single result
  static Result<List<T>> combine<T>(List<Result<T>> results) {
    final data = <T>[];
    for (final result in results) {
      if (result.isFailure) {
        return Failed(result.failure!);
      }
      data.add(result.data as T);
    }
    return Success(data);
  }

  /// Returns the first successful result or the last failure
  static Result<T> firstSuccess<T>(List<Result<T>> results) {
    Result<T>? lastFailure;
    for (final result in results) {
      if (result.isSuccess) {
        return result;
      }
      lastFailure = result;
    }
    return lastFailure ??
        const Failed(UnknownFailure(message: 'No results provided'));
  }
}

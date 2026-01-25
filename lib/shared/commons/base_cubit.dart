export 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:learn_english/utils/logger.dart';


abstract class BaseCubit<State> extends Cubit<State> {
  BaseCubit(super.initialState);

  @override
  void emit(State state) {
    if (!isClosed) {
      super.emit(state);
    } else {
      logger.w(
        '$runtimeType: Attempted to emit state after cubit was closed. State: $state',
      );
    }
  }

  void safeEmit(State state, {String? context}) {
    if (!isClosed) {
      if (context != null) {
        logger.cubit(
          '$runtimeType.$context: Emitting state: ${state.runtimeType}',
        );
      }
      super.emit(state);
    } else {
      logger.w(
        '$runtimeType.${context ?? 'safeEmit'}: Attempted to emit state after cubit was closed. State: $state',
      );
    }
  }

  Future<void> executeWithSafeEmit<T>({
    required Future<T> Function() operation,
    required State Function(T result) onSuccess,
    required State Function(String error) onError,
    State? loadingState,
    String? context,
  }) async {
    try {
      if (loadingState != null) {
        safeEmit(loadingState, context: context);
      }

      final result = await operation();
      safeEmit(onSuccess(result), context: context);
    } catch (e) {
      logger.e('$runtimeType.${context ?? 'executeWithSafeEmit'}: $e');
      safeEmit(onError(e.toString()), context: context);
    }
  }
}

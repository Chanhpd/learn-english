import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/user_progress_repository.dart';
import 'progress_state.dart';

/// Progress Cubit - manages learning progress state
class ProgressCubit extends Cubit<ProgressState> {
  final UserProgressRepository _progressRepository;

  ProgressCubit({required UserProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(const ProgressInitial());

  /// Load all user progress
  Future<void> loadAllProgress() async {
    emit(const ProgressLoading());

    try {
      final progressList = await _progressRepository.getAllProgress();
      emit(ProgressLoaded(progressList: progressList));
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Load progress for specific topic
  Future<void> loadTopicProgress(int topicId) async {
    emit(const ProgressLoading());

    try {
      final progress = await _progressRepository.getTopicProgress(topicId);
      emit(TopicProgressLoaded(progress: progress));
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Mark word as completed (increment)
  Future<void> markWordCompleted({
    required int topicId,
    int? vocabularyId,
  }) async {
    try {
      await _progressRepository.updateTopicProgress(
        topicId: topicId,
        action: 'increment',
        vocabularyId: vocabularyId,
      );

      // Reload topic progress to get updated data
      await loadTopicProgress(topicId);
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Undo word completion (decrement)
  Future<void> undoWordCompletion({
    required int topicId,
    int? vocabularyId,
  }) async {
    try {
      await _progressRepository.updateTopicProgress(
        topicId: topicId,
        action: 'decrement',
        vocabularyId: vocabularyId,
      );

      // Reload topic progress
      await loadTopicProgress(topicId);
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Reset topic progress
  Future<void> resetTopicProgress(int topicId) async {
    try {
      await _progressRepository.updateTopicProgress(
        topicId: topicId,
        action: 'reset',
      );

      // Reload topic progress
      await loadTopicProgress(topicId);
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Load learning statistics
  Future<void> loadStatistics() async {
    emit(const ProgressLoading());

    try {
      final statistics = await _progressRepository.getStatistics();
      emit(StatisticsLoaded(statistics: statistics));
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Load progress by HSK level
  Future<void> loadProgressByLevel(String level) async {
    emit(const ProgressLoading());

    try {
      final progressList = await _progressRepository.getProgressByLevel(level);
      emit(ProgressByLevelLoaded(
        level: level,
        progressList: progressList,
      ));
    } catch (e) {
      emit(ProgressError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Parse error message
  String _parseErrorMessage(String error) {
    if (error.contains('Exception:')) {
      return error.replaceAll('Exception:', '').trim();
    }
    return error;
  }
}

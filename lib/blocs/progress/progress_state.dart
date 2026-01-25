import 'package:equatable/equatable.dart';
import '../../models/entities/user_topic_progress.dart';
import '../../models/entities/progress_statistics.dart';

/// Progress states
abstract class ProgressState extends Equatable {
  const ProgressState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class ProgressInitial extends ProgressState {
  const ProgressInitial();
}

/// Loading state
class ProgressLoading extends ProgressState {
  const ProgressLoading();
}

/// All progress loaded
class ProgressLoaded extends ProgressState {
  final List<UserTopicProgress> progressList;

  const ProgressLoaded({required this.progressList});

  @override
  List<Object?> get props => [progressList];
}

/// Topic progress loaded
class TopicProgressLoaded extends ProgressState {
  final UserTopicProgress progress;

  const TopicProgressLoaded({required this.progress});

  @override
  List<Object?> get props => [progress];
}

/// Progress updated successfully
class ProgressUpdated extends ProgressState {
  final int completedWords;
  final int totalWords;
  final double progressPercentage;
  final String masteryLevel;

  const ProgressUpdated({
    required this.completedWords,
    required this.totalWords,
    required this.progressPercentage,
    required this.masteryLevel,
  });

  @override
  List<Object?> get props => [
        completedWords,
        totalWords,
        progressPercentage,
        masteryLevel,
      ];
}

/// Statistics loaded
class StatisticsLoaded extends ProgressState {
  final ProgressStatistics statistics;

  const StatisticsLoaded({required this.statistics});

  @override
  List<Object?> get props => [statistics];
}

/// Progress by level loaded
class ProgressByLevelLoaded extends ProgressState {
  final String level;
  final List<Map<String, dynamic>> progressList;

  const ProgressByLevelLoaded({
    required this.level,
    required this.progressList,
  });

  @override
  List<Object?> get props => [level, progressList];
}

/// Error state
class ProgressError extends ProgressState {
  final String message;

  const ProgressError({required this.message});

  @override
  List<Object?> get props => [message];
}

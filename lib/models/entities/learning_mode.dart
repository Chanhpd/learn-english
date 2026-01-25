import 'package:equatable/equatable.dart';

enum LearningModeType {
  flashcard,
  list,
  srs, // Spaced Repetition System
}

class LearningMode extends Equatable {
  final LearningModeType type;
  final String name;
  final String description;
  final String iconEmoji;
  final bool isRecommended;

  const LearningMode({
    required this.type,
    required this.name,
    required this.description,
    required this.iconEmoji,
    this.isRecommended = false,
  });

  @override
  List<Object?> get props => [type, name, description, iconEmoji, isRecommended];
}

class LearningSession extends Equatable {
  final String id;
  final LearningModeType mode;
  final String level;
  final String? topic;
  final List<int> wordIds;
  final int currentIndex;
  final int correctAnswers;
  final int totalAnswers;
  final DateTime startTime;
  final DateTime? endTime;
  final bool isCompleted;

  const LearningSession({
    required this.id,
    required this.mode,
    required this.level,
    this.topic,
    required this.wordIds,
    this.currentIndex = 0,
    this.correctAnswers = 0,
    this.totalAnswers = 0,
    required this.startTime,
    this.endTime,
    this.isCompleted = false,
  });

  LearningSession copyWith({
    String? id,
    LearningModeType? mode,
    String? level,
    String? topic,
    List<int>? wordIds,
    int? currentIndex,
    int? correctAnswers,
    int? totalAnswers,
    DateTime? startTime,
    DateTime? endTime,
    bool? isCompleted,
  }) {
    return LearningSession(
      id: id ?? this.id,
      mode: mode ?? this.mode,
      level: level ?? this.level,
      topic: topic ?? this.topic,
      wordIds: wordIds ?? this.wordIds,
      currentIndex: currentIndex ?? this.currentIndex,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      totalAnswers: totalAnswers ?? this.totalAnswers,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  @override
  List<Object?> get props => [
        id,
        mode,
        level,
        topic,
        wordIds,
        currentIndex,
        correctAnswers,
        totalAnswers,
        startTime,
        endTime,
        isCompleted,
      ];
}
import 'package:equatable/equatable.dart';

/// Model for tracking vocabulary learning progress
class VocabularyProgress extends Equatable {
  final int vocabularyId;
  final int hskLevel;
  final int correctCount; // Number of times answered correctly
  final int incorrectCount; // Number of times answered incorrectly
  final bool isLearned; // Marked as learned when correctCount >= threshold
  final DateTime? lastReviewedAt;
  final DateTime? learnedAt;
  final DateTime createdAt;

  const VocabularyProgress({
    required this.vocabularyId,
    required this.hskLevel,
    this.correctCount = 0,
    this.incorrectCount = 0,
    this.isLearned = false,
    this.lastReviewedAt,
    this.learnedAt,
    required this.createdAt,
  });

  /// Threshold for considering a word as learned
  static const int learnedThreshold = 3;

  /// Calculate mastery level (0-100)
  double get masteryLevel {
    final total = correctCount + incorrectCount;
    if (total == 0) return 0;
    return (correctCount / total) * 100;
  }

  /// Check if should be marked as learned
  bool get shouldMarkAsLearned => correctCount >= learnedThreshold;

  /// From database map
  factory VocabularyProgress.fromMap(Map<String, dynamic> map) {
    return VocabularyProgress(
      vocabularyId: map['vocabulary_id'] as int,
      hskLevel: map['hsk_level'] as int,
      correctCount: map['correct_count'] as int? ?? 0,
      incorrectCount: map['incorrect_count'] as int? ?? 0,
      isLearned: (map['is_learned'] as int? ?? 0) == 1,
      lastReviewedAt: map['last_reviewed_at'] != null
          ? DateTime.parse(map['last_reviewed_at'] as String)
          : null,
      learnedAt: map['learned_at'] != null
          ? DateTime.parse(map['learned_at'] as String)
          : null,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  /// To database map
  Map<String, dynamic> toMap() {
    return {
      'vocabulary_id': vocabularyId,
      'hsk_level': hskLevel,
      'correct_count': correctCount,
      'incorrect_count': incorrectCount,
      'is_learned': isLearned ? 1 : 0,
      'last_reviewed_at': lastReviewedAt?.toIso8601String(),
      'learned_at': learnedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Copy with method for immutability
  VocabularyProgress copyWith({
    int? vocabularyId,
    int? hskLevel,
    int? correctCount,
    int? incorrectCount,
    bool? isLearned,
    DateTime? lastReviewedAt,
    DateTime? learnedAt,
    DateTime? createdAt,
  }) {
    return VocabularyProgress(
      vocabularyId: vocabularyId ?? this.vocabularyId,
      hskLevel: hskLevel ?? this.hskLevel,
      correctCount: correctCount ?? this.correctCount,
      incorrectCount: incorrectCount ?? this.incorrectCount,
      isLearned: isLearned ?? this.isLearned,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      learnedAt: learnedAt ?? this.learnedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  /// Create a new progress entry for a vocabulary
  factory VocabularyProgress.createNew({
    required int vocabularyId,
    required int hskLevel,
  }) {
    return VocabularyProgress(
      vocabularyId: vocabularyId,
      hskLevel: hskLevel,
      createdAt: DateTime.now(),
    );
  }

  /// Update progress after answering a question
  VocabularyProgress recordAnswer({required bool isCorrect}) {
    final now = DateTime.now();
    final newCorrectCount = isCorrect ? correctCount + 1 : correctCount;
    final newIncorrectCount = isCorrect ? incorrectCount : incorrectCount + 1;
    final shouldBeMarkedLearned = newCorrectCount >= learnedThreshold;
    
    return copyWith(
      correctCount: newCorrectCount,
      incorrectCount: newIncorrectCount,
      isLearned: shouldBeMarkedLearned,
      lastReviewedAt: now,
      learnedAt: shouldBeMarkedLearned && !isLearned ? now : learnedAt,
    );
  }

  @override
  List<Object?> get props => [
        vocabularyId,
        hskLevel,
        correctCount,
        incorrectCount,
        isLearned,
        lastReviewedAt,
        learnedAt,
        createdAt,
      ];
}

/// Summary statistics for vocabulary progress
class VocabularyProgressSummary {
  final int totalWords;
  final int learnedWords;
  final int inProgressWords;
  final int notStartedWords;
  final double overallMastery;

  const VocabularyProgressSummary({
    required this.totalWords,
    required this.learnedWords,
    required this.inProgressWords,
    required this.notStartedWords,
    required this.overallMastery,
  });

  double get learnedPercentage => 
      totalWords > 0 ? (learnedWords / totalWords) * 100 : 0;
}

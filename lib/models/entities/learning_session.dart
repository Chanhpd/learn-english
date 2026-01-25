import 'package:equatable/equatable.dart';

/// Enum cho loại bài học
enum LearningMode {
  review('review'),           // Xem lại
  flashcard('flashcard'),     // Thẻ ghi nhớ
  spelling('spelling'),       // Chính tả
  quiz('quiz');              // Câu đố

  final String value;
  const LearningMode(this.value);

  static LearningMode fromString(String value) {
    return LearningMode.values.firstWhere(
      (mode) => mode.value == value,
      orElse: () => LearningMode.review,
    );
  }
}

/// Model lưu thông tin một session học
class LearningSession extends Equatable {
  final String id;
  final String userId;
  final int lessonId;
  final String lessonTitle;
  final LearningMode mode;
  
  // Thống kê session
  final int totalWords;           // Tổng số từ trong session
  final int completedWords;       // Số từ đã hoàn thành
  final int correctAnswers;       // Số câu trả lời đúng
  final int wrongAnswers;         // Số câu trả lời sai
  final double accuracy;          // Độ chính xác (0.0 - 1.0)
  
  // Thời gian
  final DateTime startedAt;
  final DateTime? completedAt;
  final int durationSeconds;      // Thời gian học (giây)
  
  // Metadata
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;

  const LearningSession({
    required this.id,
    required this.userId,
    required this.lessonId,
    required this.lessonTitle,
    required this.mode,
    this.totalWords = 0,
    this.completedWords = 0,
    this.correctAnswers = 0,
    this.wrongAnswers = 0,
    this.accuracy = 0.0,
    required this.startedAt,
    this.completedAt,
    this.durationSeconds = 0,
    this.isCompleted = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory LearningSession.fromJson(Map<String, dynamic> json) {
    return LearningSession(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      lessonId: json['lesson_id'] as int? ?? 0,
      lessonTitle: json['lesson_title'] as String? ?? '',
      mode: LearningMode.fromString(json['mode'] as String? ?? 'review'),
      totalWords: json['total_words'] as int? ?? 0,
      completedWords: json['completed_words'] as int? ?? 0,
      correctAnswers: json['correct_answers'] as int? ?? 0,
      wrongAnswers: json['wrong_answers'] as int? ?? 0,
      accuracy: (json['accuracy'] as num?)?.toDouble() ?? 0.0,
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'] as String)
          : DateTime.now(),
      completedAt: json['completed_at'] != null
          ? DateTime.parse(json['completed_at'] as String)
          : null,
      durationSeconds: json['duration_seconds'] as int? ?? 0,
      isCompleted: json['is_completed'] as bool? ?? false,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'lesson_id': lessonId,
      'lesson_title': lessonTitle,
      'mode': mode.value,
      'total_words': totalWords,
      'completed_words': completedWords,
      'correct_answers': correctAnswers,
      'wrong_answers': wrongAnswers,
      'accuracy': accuracy,
      'started_at': startedAt.toIso8601String(),
      'completed_at': completedAt?.toIso8601String(),
      'duration_seconds': durationSeconds,
      'is_completed': isCompleted,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  LearningSession copyWith({
    String? id,
    String? userId,
    int? lessonId,
    String? lessonTitle,
    LearningMode? mode,
    int? totalWords,
    int? completedWords,
    int? correctAnswers,
    int? wrongAnswers,
    double? accuracy,
    DateTime? startedAt,
    DateTime? completedAt,
    int? durationSeconds,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return LearningSession(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      lessonId: lessonId ?? this.lessonId,
      lessonTitle: lessonTitle ?? this.lessonTitle,
      mode: mode ?? this.mode,
      totalWords: totalWords ?? this.totalWords,
      completedWords: completedWords ?? this.completedWords,
      correctAnswers: correctAnswers ?? this.correctAnswers,
      wrongAnswers: wrongAnswers ?? this.wrongAnswers,
      accuracy: accuracy ?? this.accuracy,
      startedAt: startedAt ?? this.startedAt,
      completedAt: completedAt ?? this.completedAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Cập nhật khi trả lời đúng
  LearningSession onCorrectAnswer() {
    final newCorrectAnswers = correctAnswers + 1;
    final total = newCorrectAnswers + wrongAnswers;
    final newAccuracy = total > 0 ? newCorrectAnswers / total : 0.0;

    return copyWith(
      correctAnswers: newCorrectAnswers,
      accuracy: newAccuracy,
      completedWords: completedWords + 1,
      updatedAt: DateTime.now(),
    );
  }

  /// Cập nhật khi trả lời sai
  LearningSession onWrongAnswer() {
    final newWrongAnswers = wrongAnswers + 1;
    final total = correctAnswers + newWrongAnswers;
    final newAccuracy = total > 0 ? correctAnswers / total : 0.0;

    return copyWith(
      wrongAnswers: newWrongAnswers,
      accuracy: newAccuracy,
      completedWords: completedWords + 1,
      updatedAt: DateTime.now(),
    );
  }

  /// Hoàn thành session
  LearningSession complete() {
    final duration = DateTime.now().difference(startedAt).inSeconds;
    
    return copyWith(
      isCompleted: true,
      completedAt: DateTime.now(),
      durationSeconds: duration,
      updatedAt: DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        lessonId,
        lessonTitle,
        mode,
        totalWords,
        completedWords,
        correctAnswers,
        wrongAnswers,
        accuracy,
        startedAt,
        completedAt,
        durationSeconds,
        isCompleted,
        createdAt,
        updatedAt,
      ];
}

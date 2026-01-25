import 'package:equatable/equatable.dart';

import '../../models/exam/hsk_exam_models.dart';

/// Base state for HSK Exam feature
abstract class HskExamState extends Equatable {
  const HskExamState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class HskExamInitial extends HskExamState {
  const HskExamInitial();
}

/// Loading exams list
class HskExamLoading extends HskExamState {
  const HskExamLoading();
}

/// Exams list loaded successfully
class HskExamListLoaded extends HskExamState {
  final int hskLevel;
  final List<HskExam> exams;

  const HskExamListLoaded({
    required this.hskLevel,
    required this.exams,
  });

  @override
  List<Object?> get props => [hskLevel, exams];
}

/// Single exam loaded - showing section selection
class HskExamLoaded extends HskExamState {
  final HskExam exam;

  const HskExamLoaded({required this.exam});

  @override
  List<Object?> get props => [exam];
}

/// Exam section in progress
class HskExamInProgress extends HskExamState {
  final HskExam exam;
  final ExamSection section;
  final int currentPartIndex;
  final int currentQuestionIndex;
  final Map<int, String> userAnswers;
  final int remainingTimeSeconds;
  final bool isPaused;
  final bool isAudioPlaying;
  final Duration? audioPosition;

  const HskExamInProgress({
    required this.exam,
    required this.section,
    required this.currentPartIndex,
    required this.currentQuestionIndex,
    required this.userAnswers,
    required this.remainingTimeSeconds,
    this.isPaused = false,
    this.isAudioPlaying = false,
    this.audioPosition,
  });

  /// Get current part
  ExamPart get currentPart => section.parts[currentPartIndex];

  /// Get current question
  ExamQuestion get currentQuestion => currentPart.questions[currentQuestionIndex];

  /// Get total questions answered
  int get answeredCount => userAnswers.length;

  /// Get total questions in section
  int get totalQuestions => section.totalQuestions;

  /// Get progress percentage
  double get progress => totalQuestions > 0 ? answeredCount / totalQuestions : 0;

  /// Check if current question is answered
  bool get isCurrentQuestionAnswered => 
      userAnswers.containsKey(currentQuestion.questionNumber);

  /// Get user's answer for current question
  String? get currentAnswer => userAnswers[currentQuestion.questionNumber];

  /// Get all questions in flattened list
  List<ExamQuestion> get allQuestions => section.getAllQuestions();

  /// Get current question index in all questions
  int get currentQuestionOverallIndex {
    int index = 0;
    for (int i = 0; i < currentPartIndex; i++) {
      index += section.parts[i].questions.length;
    }
    return index + currentQuestionIndex;
  }

  @override
  List<Object?> get props => [
        exam,
        section,
        currentPartIndex,
        currentQuestionIndex,
        userAnswers,
        remainingTimeSeconds,
        isPaused,
        isAudioPlaying,
        audioPosition,
      ];

  HskExamInProgress copyWith({
    HskExam? exam,
    ExamSection? section,
    int? currentPartIndex,
    int? currentQuestionIndex,
    Map<int, String>? userAnswers,
    int? remainingTimeSeconds,
    bool? isPaused,
    bool? isAudioPlaying,
    Duration? audioPosition,
  }) {
    return HskExamInProgress(
      exam: exam ?? this.exam,
      section: section ?? this.section,
      currentPartIndex: currentPartIndex ?? this.currentPartIndex,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      userAnswers: userAnswers ?? this.userAnswers,
      remainingTimeSeconds: remainingTimeSeconds ?? this.remainingTimeSeconds,
      isPaused: isPaused ?? this.isPaused,
      isAudioPlaying: isAudioPlaying ?? this.isAudioPlaying,
      audioPosition: audioPosition ?? this.audioPosition,
    );
  }
}

/// Exam completed - showing results
class HskExamCompleted extends HskExamState {
  final HskExam exam;
  final ExamSection section;
  final Map<int, String> userAnswers;
  final int correctAnswers;
  final int totalTimeSeconds;

  const HskExamCompleted({
    required this.exam,
    required this.section,
    required this.userAnswers,
    required this.correctAnswers,
    required this.totalTimeSeconds,
  });

  int get totalQuestions => section.totalQuestions;
  
  double get percentage => totalQuestions > 0 
      ? (correctAnswers / totalQuestions) * 100 
      : 0.0;

  bool get isPassed => percentage >= 60;

  String get grade {
    if (percentage >= 90) return 'A';
    if (percentage >= 80) return 'B';
    if (percentage >= 70) return 'C';
    if (percentage >= 60) return 'D';
    return 'F';
  }

  @override
  List<Object?> get props => [
        exam,
        section,
        userAnswers,
        correctAnswers,
        totalTimeSeconds,
      ];
}

/// Error state
class HskExamError extends HskExamState {
  final String message;
  final String? errorCode;

  const HskExamError({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

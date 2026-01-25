import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../models/exam/hsk_exam_models.dart';
import '../../repositories/exam_repository.dart';
import '../../utils/logger.dart';
import 'hsk_exam_state.dart';

final _logger = MyLogger();

/// Cubit for managing HSK Exam state and logic
class HskExamCubit extends Cubit<HskExamState> {
  final ExamRepository _repository;
  Timer? _timer;
  int _totalTimeSpent = 0;

  HskExamCubit({ExamRepository? repository})
      : _repository = repository ?? ExamRepositoryImpl(),
        super(const HskExamInitial());

  /// Load all exams for a specific HSK level
  Future<void> loadExamsByLevel(int level) async {
    try {
      emit(const HskExamLoading());
      final levelExams = await _repository.loadExamsByLevel(level);
      emit(HskExamListLoaded(
        hskLevel: level,
        exams: levelExams.exams,
      ));
    } catch (e) {
      _logger.e('[HskExamCubit] Error loading exams: $e');
      emit(HskExamError(message: 'Không thể tải danh sách bài thi: $e'));
    }
  }

  /// Select an exam to view sections
  Future<void> selectExam(String examId, int level) async {
    try {
      emit(const HskExamLoading());
      final exam = await _repository.loadExamById(examId, level);
      if (exam != null) {
        emit(HskExamLoaded(exam: exam));
      } else {
        emit(const HskExamError(message: 'Không tìm thấy bài thi'));
      }
    } catch (e) {
      _logger.e('[HskExamCubit] Error selecting exam: $e');
      emit(HskExamError(message: 'Lỗi khi tải bài thi: $e'));
    }
  }

  /// Start an exam section (listening or reading)
  void startExamSection(HskExam exam, SectionType sectionType) {
    final section = exam.getSectionByType(sectionType);
    if (section == null) {
      emit(const HskExamError(message: 'Không tìm thấy phần thi'));
      return;
    }

    _totalTimeSpent = 0;
    emit(HskExamInProgress(
      exam: exam,
      section: section,
      currentPartIndex: 0,
      currentQuestionIndex: 0,
      userAnswers: {},
      remainingTimeSeconds: section.timeLimitMinutes * 60,
    ));

    _startTimer();
  }

  /// Start the countdown timer
  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final currentState = state;
      if (currentState is HskExamInProgress && !currentState.isPaused) {
        if (currentState.remainingTimeSeconds <= 0) {
          _submitExam();
        } else {
          _totalTimeSpent++;
          emit(currentState.copyWith(
            remainingTimeSeconds: currentState.remainingTimeSeconds - 1,
          ));
        }
      }
    });
  }

  /// Pause the exam
  void pauseExam() {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      emit(currentState.copyWith(isPaused: true));
    }
  }

  /// Resume the exam
  void resumeExam() {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      emit(currentState.copyWith(isPaused: false));
    }
  }

  /// Answer a question
  void answerQuestion(int questionNumber, String answer) {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      final newAnswers = Map<int, String>.from(currentState.userAnswers);
      newAnswers[questionNumber] = answer;
      emit(currentState.copyWith(userAnswers: newAnswers));
    }
  }

  /// Navigate to next question
  void nextQuestion() {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      final currentPart = currentState.currentPart;
      final nextQuestionIndex = currentState.currentQuestionIndex + 1;

      if (nextQuestionIndex < currentPart.questions.length) {
        // Move to next question in current part
        emit(currentState.copyWith(currentQuestionIndex: nextQuestionIndex));
      } else {
        // Move to next part
        final nextPartIndex = currentState.currentPartIndex + 1;
        if (nextPartIndex < currentState.section.parts.length) {
          emit(currentState.copyWith(
            currentPartIndex: nextPartIndex,
            currentQuestionIndex: 0,
          ));
        } else {
          // All questions completed, submit exam
          _submitExam();
        }
      }
    }
  }

  /// Navigate to previous question
  void previousQuestion() {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      final prevQuestionIndex = currentState.currentQuestionIndex - 1;

      if (prevQuestionIndex >= 0) {
        // Move to previous question in current part
        emit(currentState.copyWith(currentQuestionIndex: prevQuestionIndex));
      } else {
        // Move to previous part
        final prevPartIndex = currentState.currentPartIndex - 1;
        if (prevPartIndex >= 0) {
          final prevPart = currentState.section.parts[prevPartIndex];
          emit(currentState.copyWith(
            currentPartIndex: prevPartIndex,
            currentQuestionIndex: prevPart.questions.length - 1,
          ));
        }
      }
    }
  }

  /// Jump to a specific question
  void goToQuestion(int partIndex, int questionIndex) {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      if (partIndex >= 0 && 
          partIndex < currentState.section.parts.length &&
          questionIndex >= 0 &&
          questionIndex < currentState.section.parts[partIndex].questions.length) {
        emit(currentState.copyWith(
          currentPartIndex: partIndex,
          currentQuestionIndex: questionIndex,
        ));
      }
    }
  }

  /// Jump to a specific question by question number
  void goToQuestionByNumber(int questionNumber) {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      for (int partIndex = 0; partIndex < currentState.section.parts.length; partIndex++) {
        final part = currentState.section.parts[partIndex];
        for (int qIndex = 0; qIndex < part.questions.length; qIndex++) {
          if (part.questions[qIndex].questionNumber == questionNumber) {
            goToQuestion(partIndex, qIndex);
            return;
          }
        }
      }
    }
  }

  /// Submit the exam
  void _submitExam() {
    _timer?.cancel();
    final currentState = state;
    if (currentState is HskExamInProgress) {
      // Calculate correct answers
      int correctCount = 0;
      final allQuestions = currentState.section.getAllQuestions();
      for (final question in allQuestions) {
        final userAnswer = currentState.userAnswers[question.questionNumber];
        if (userAnswer != null && question.isCorrect(userAnswer)) {
          correctCount++;
        }
      }

      emit(HskExamCompleted(
        exam: currentState.exam,
        section: currentState.section,
        userAnswers: currentState.userAnswers,
        correctAnswers: correctCount,
        totalTimeSeconds: _totalTimeSpent,
      ));
    }
  }

  /// Force submit exam (user clicks submit button)
  void submitExam() {
    _submitExam();
  }

  /// Update audio playing state
  void updateAudioState({bool? isPlaying, Duration? position}) {
    final currentState = state;
    if (currentState is HskExamInProgress) {
      emit(currentState.copyWith(
        isAudioPlaying: isPlaying,
        audioPosition: position,
      ));
    }
  }

  /// Retry the same section
  void retrySection() {
    final currentState = state;
    if (currentState is HskExamCompleted) {
      _totalTimeSpent = 0;
      emit(HskExamInProgress(
        exam: currentState.exam,
        section: currentState.section,
        currentPartIndex: 0,
        currentQuestionIndex: 0,
        userAnswers: {},
        remainingTimeSeconds: currentState.section.timeLimitMinutes * 60,
      ));
      _startTimer();
    }
  }

  /// Go back to exam selection
  void backToExamSelection() {
    _timer?.cancel();
    final currentState = state;
    HskExam? exam;
    
    if (currentState is HskExamInProgress) {
      exam = currentState.exam;
    } else if (currentState is HskExamCompleted) {
      exam = currentState.exam;
    } else if (currentState is HskExamLoaded) {
      exam = currentState.exam;
    }

    if (exam != null) {
      emit(HskExamLoaded(exam: exam));
    }
  }

  /// Reset to initial state
  void reset() {
    _timer?.cancel();
    _totalTimeSpent = 0;
    emit(const HskExamInitial());
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}

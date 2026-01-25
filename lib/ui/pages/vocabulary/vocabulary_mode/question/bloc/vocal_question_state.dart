part of 'vocal_question_cubit.dart';

enum QuestionType {
  fillInBlank, // Điền vào chỗ trống
}

class QuestionData {
  final Vocabulary vocabulary;
  final QuestionType type;
  final List<String> sentences; // 3 câu ví dụ
  final List<String> options;
  final String correctAnswer;

  QuestionData({
    required this.vocabulary,
    required this.type,
    required this.sentences,
    required this.options,
    required this.correctAnswer,
  });

  // Helper getters for backward compatibility
  String get word => vocabulary.word;
  String get meaning => vocabulary.meaningVi ?? vocabulary.meaning;
  String get sentence => sentences.isNotEmpty ? sentences[0] : '';
}

class QuestionResult {
  final String question;
  final String correctAnswer;
  final String userAnswer;
  final bool isCorrect;
  final String word;
  final String meaning;

  QuestionResult({
    required this.question,
    required this.correctAnswer,
    required this.userAnswer,
    required this.isCorrect,
    required this.word,
    required this.meaning,
  });
}

abstract class VocalQuestionState {
  const VocalQuestionState();
}

class VocalQuestionInitial extends VocalQuestionState {
  const VocalQuestionInitial();
}

class VocalQuestionLoading extends VocalQuestionState {
  const VocalQuestionLoading();
}

class VocalQuestionAnswering extends VocalQuestionState {
  final List<QuestionData> questions;
  final int currentIndex;
  final String? selectedAnswer;
  final bool isChecking;
  final List<QuestionResult> results;

  const VocalQuestionAnswering({
    required this.questions,
    required this.currentIndex,
    this.selectedAnswer,
    required this.isChecking,
    required this.results,
  });

  VocalQuestionAnswering copyWith({
    List<QuestionData>? questions,
    int? currentIndex,
    String? selectedAnswer,
    bool? isChecking,
    List<QuestionResult>? results,
  }) {
    return VocalQuestionAnswering(
      questions: questions ?? this.questions,
      currentIndex: currentIndex ?? this.currentIndex,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      isChecking: isChecking ?? this.isChecking,
      results: results ?? this.results,
    );
  }
}

class VocalQuestionCompleted extends VocalQuestionState {
  final List<QuestionData> questions;
  final List<QuestionResult> results;
  final int correctCount;
  final int accuracy;

  const VocalQuestionCompleted({
    required this.questions,
    required this.results,
    required this.correctCount,
    required this.accuracy,
  });
}

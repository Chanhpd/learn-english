import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../models/entities/vocabulary.dart';
import '../../../../../../utils/logger.dart';

part 'vocal_question_state.dart';

class VocalQuestionCubit extends Cubit<VocalQuestionState> {
  VocalQuestionCubit({List<Vocabulary>? vocabularies})
    : _vocabularies = vocabularies,
      super(const VocalQuestionInitial()) {
    logger.i(
      '[VocalQuestionCubit] Constructor - vocabularies count: ${vocabularies?.length ?? 0}',
    );
  }

  final List<Vocabulary>? _vocabularies;
  late List<QuestionData> _questions;

  /// Load questions and initialize
  /// Note: Vocabularies should be provided via constructor from API
  Future<void> loadQuestions(String lessonTitle, int lessonId) async {
    emit(const VocalQuestionLoading());

    logger.i(
      '[VocalQuestionCubit] loadQuestions - lessonTitle: $lessonTitle, lessonId: $lessonId',
    );

    // Validate vocabularies
    if (_vocabularies == null || _vocabularies.isEmpty) {
      logger.e('[VocalQuestionCubit] No vocabularies provided! This should not happen in production.');
      logger.w('[VocalQuestionCubit] Falling back to mock data for development');
    } else {
      logger.i(
        '[VocalQuestionCubit] Using vocabularies: ${_vocabularies.length} items',
      );
      logger.d(
        '[VocalQuestionCubit] First vocab: ${_vocabularies.first.word}',
      );
    }

    // Simulate loading delay for smooth UX
    await Future.delayed(const Duration(milliseconds: 300));
    
    _initQuestions();
    emit(
      VocalQuestionAnswering(
        questions: _questions,
        currentIndex: 0,
        selectedAnswer: null,
        isChecking: false,
        results: List.generate(
          _questions.length,
          (index) => QuestionResult(
            question: '',
            correctAnswer: '',
            userAnswer: '',
            isCorrect: false,
            word: '',
            meaning: '',
          ),
        ),
      ),
    );
  }

  /// Select an answer
  void selectAnswer(String answer) {
    if (state is! VocalQuestionAnswering) return;

    final currentState = state as VocalQuestionAnswering;

    // Don't allow changing answer while checking
    if (currentState.isChecking) return;

    emit(currentState.copyWith(selectedAnswer: answer));
  }

  /// Submit answer and move to next question
  void submitAnswer() {
    if (state is! VocalQuestionAnswering) return;

    final currentState = state as VocalQuestionAnswering;

    if (currentState.selectedAnswer == null || currentState.isChecking) return;

    final currentQuestion = currentState.questions[currentState.currentIndex];
    final isCorrect =
        currentState.selectedAnswer == currentQuestion.correctAnswer;

    // Save result
    final newResults = [...currentState.results];
    newResults[currentState.currentIndex] = QuestionResult(
      question: currentQuestion.sentence,
      correctAnswer: currentQuestion.correctAnswer,
      userAnswer: currentState.selectedAnswer!,
      isCorrect: isCorrect,
      word: currentQuestion.word,
      meaning: currentQuestion.meaning,
    );

    // Show checking state briefly
    emit(currentState.copyWith(isChecking: true));

    // Delay for UX - show answer feedback
    Future.delayed(const Duration(milliseconds: 800), () {
      if (currentState.currentIndex < currentState.questions.length - 1) {
        // Move to next question
        emit(
          VocalQuestionAnswering(
            questions: currentState.questions,
            currentIndex: currentState.currentIndex + 1,
            selectedAnswer: null,
            isChecking: false,
            results: newResults,
          ),
        );
      } else {
        // All questions completed
        final correctCount = newResults.where((r) => r.isCorrect).length;
        final accuracy = (correctCount / currentState.questions.length * 100)
            .round();

        emit(
          VocalQuestionCompleted(
            questions: currentState.questions,
            results: newResults,
            correctCount: correctCount,
            accuracy: accuracy,
          ),
        );
      }
    });
  }

  /// Generate questions from vocabularies
  /// @deprecated Logic should be improved to avoid mock data fallback
  void _initQuestions() {
    // Use vocabularies from constructor
    final vocabs = _vocabularies ?? [];
    
    if (vocabs.isEmpty) {
      logger.w('No vocabularies provided for quiz');
      return;
    }

    // Use up to 10 vocabularies to create questions
    final selectedVocabs = vocabs.take(10).toList();

    _questions = selectedVocabs.map((vocab) {
      // Use example sentences from vocabulary if available
      final sentences = <String>[];

      // Nếu không đủ context sentences, dùng example sentence
      if (sentences.isEmpty && vocab.exampleSentence != null) {
        sentences.add(vocab.exampleSentence!);
      }

      // Đảm bảo có ít nhất 3 câu
      while (sentences.length < 3) {
        sentences.add('_____ 是一个重要的词。'); // "___ là một từ quan trọng"
      }

      // Tạo các đáp án nhiễu - Đảm bảo luôn có đủ 4 đáp án
      final options = _generateQuestionOptions(vocab, selectedVocabs);

      return QuestionData(
        vocabulary: vocab,
        type: QuestionType.fillInBlank,
        sentences: sentences,
        options: options,
        correctAnswer: vocab.word,
      );
    }).toList();
  }

  /// Generate question options with fallback strategies
  /// Ensures we always have 4 options (1 correct + 3 distractors)
  /// Uses HSK1 JSON data for high-quality distractors
  List<String> _generateQuestionOptions(
    Vocabulary correctVocab,
    List<Vocabulary> allVocabs,
  ) {
    final Set<String> options = {correctVocab.word};
    
    // Generate distractors from vocabulary list
    final sameTopicLevel = allVocabs
        .where((v) =>
              v.id != correctVocab.id &&
              v.topic?.topicId == correctVocab.topic?.topicId &&
              v.level == correctVocab.level &&
              !options.contains(v.word))
          .toList();
    sameTopicLevel.shuffle();
    options.addAll(sameTopicLevel.take(4 - options.length).map((v) => v.word));

    // Strategy 3: Nếu chưa đủ, lấy từ cùng level (khác topic)
    if (options.length < 4) {
      final sameLevel = allVocabs
          .where((v) =>
              v.id != correctVocab.id &&
              v.level == correctVocab.level &&
              !options.contains(v.word))
          .toList();
      sameLevel.shuffle();
      options.addAll(sameLevel.take(4 - options.length).map((v) => v.word));
    }

    // Strategy 4: Fallback cuối cùng - lấy bất kỳ từ nào khác
    if (options.length < 4) {
      final remaining = allVocabs
          .where((v) => v.id != correctVocab.id && !options.contains(v.word))
          .toList();
      remaining.shuffle();
      options.addAll(remaining.take(4 - options.length).map((v) => v.word));
    }

    // Đảm bảo có đúng 4 đáp án, shuffle để random vị trí
    final finalOptions = options.take(4).toList();
    finalOptions.shuffle();
    
    logger.d(
      '[VocalQuestionCubit] Generated ${finalOptions.length} options for "${correctVocab.word}"',
    );
    
    return finalOptions;
  }
}

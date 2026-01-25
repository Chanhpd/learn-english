import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../models/entities/vocabulary.dart';
import '../../../../../../utils/logger.dart';

part 'vocal_flashcard_state.dart';
final _logger = MyLogger();


class VocalFlashcardCubit extends Cubit<VocalFlashcardState> {
  VocalFlashcardCubit({List<Vocabulary>? vocabularies}) 
      : _flashcards = vocabularies,
        super(const VocalFlashcardInitial()) {
    _logger.i('[VocalFlashcardCubit] Constructor - vocabularies count: ${vocabularies?.length ?? 0}');
  }

  // Flashcard data
  final List<Vocabulary>? _flashcards;

  /// Load flashcards and show mode selection
  /// Note: Vocabularies should be provided via constructor from API
  void loadFlashcards(String lessonTitle, int lessonId) {
    emit(const VocalFlashcardLoading());

    _logger.i('[VocalFlashcardCubit] loadFlashcards - lessonTitle: $lessonTitle, lessonId: $lessonId');

    // Validate vocabularies
    if (_flashcards == null || _flashcards.isEmpty) {
      _logger.e('[VocalFlashcardCubit] No vocabularies provided! This should not happen in production.');
      // For development, fallback to mock data but log error
      _logger.w('[VocalFlashcardCubit] Falling back to mock data for development');
      // _loadMockFlashcards();
    }

    _logger.i('[VocalFlashcardCubit] Using vocabularies: ${_flashcards!.length} items');
    _logger.d('[VocalFlashcardCubit] First vocab: ${_flashcards.first.word}');

    // Simulate loading delay for smooth UX
    Future.delayed(const Duration(milliseconds: 300), () {
      emit(const VocalFlashcardModeSelection());
    });
  }

  /// Start learning with selected mode
  void startLearning(FlashcardMode mode) {
    final answers = List<bool?>.filled(_flashcards!.length, null);
    emit(
      VocalFlashcardLearning(
        flashcards: _flashcards,
        currentIndex: 0,
        mode: mode,
        answers: answers,
        correctCount: 0,
        wrongCount: 0,
      ),
    );
  }

  /// Handle answer for current flashcard
  void handleAnswer(bool isCorrect) {
    if (state is! VocalFlashcardLearning) return;
    if (_flashcards == null || _flashcards.isEmpty) return;

    final currentState = state as VocalFlashcardLearning;
    final newAnswers = [...currentState.answers];
    newAnswers[currentState.currentIndex] = isCorrect;

    final newCorrectCount = newAnswers.where((a) => a == true).length;
    final newWrongCount = newAnswers.where((a) => a == false).length;

    // Delay for UX - show answer color briefly before moving to next
    Future.delayed(const Duration(milliseconds: 300), () {
      if (currentState.currentIndex < _flashcards.length - 1) {
        // Move to next flashcard
        emit(
          currentState.copyWith(
            currentIndex: currentState.currentIndex + 1,
            answers: newAnswers,
            correctCount: newCorrectCount,
            wrongCount: newWrongCount,
          ),
        );
      } else {
        // All flashcards completed
        final accuracy = (_flashcards.isNotEmpty
            ? (newCorrectCount / _flashcards.length * 100).round()
            : 0);

        emit(
          VocalFlashcardCompleted(
            flashcards: _flashcards,
            answers: newAnswers,
            correctCount: newCorrectCount,
            wrongCount: newWrongCount,
            accuracy: accuracy,
          ),
        );
      }
    });
  }

  /// Restart learning (reset to first card)
  void restartLearning() {
    if (state is! VocalFlashcardLearning) return;
    if (_flashcards == null || _flashcards.isEmpty) return;

    final currentState = state as VocalFlashcardLearning;
    final answers = List<bool?>.filled(_flashcards.length, null);

    emit(
      currentState.copyWith(
        currentIndex: 0,
        answers: answers,
        correctCount: 0,
        wrongCount: 0,
      ),
    );
  }

  /// Go back to mode selection
  void backToModeSelection() {
    emit(const VocalFlashcardModeSelection());
  }

}

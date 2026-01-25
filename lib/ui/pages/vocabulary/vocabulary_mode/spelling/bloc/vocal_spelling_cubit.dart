import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../models/entities/vocabulary.dart';
import '../../../../../../utils/logger.dart';

part 'vocal_spelling_state.dart';
final _logger = MyLogger();


class VocalSpellingCubit extends Cubit<VocalSpellingState> {
  VocalSpellingCubit({List<Vocabulary>? vocabularies}) 
      : _items = vocabularies,
        super(const VocalSpellingInitial()) {
    _logger.i('[VocalSpellingCubit] Constructor - vocabularies count: ${vocabularies?.length ?? 0}');
  }

  final List<Vocabulary>? _items;

  /// Load spelling items and initialize
  /// Note: Vocabularies should be provided via constructor from API
  void loadSpellingItems(String lessonTitle, int lessonId) {
    emit(const VocalSpellingLoading());

    _logger.i('[VocalSpellingCubit] loadSpellingItems - lessonTitle: $lessonTitle, lessonId: $lessonId');

    // Validate vocabularies
    if (_items == null || _items.isEmpty) {
      _logger.e('[VocalSpellingCubit] No vocabularies provided! This should not happen in production.');
      // For development, fallback to mock data but log error
      _logger.w('[VocalSpellingCubit] Falling back to mock data for development');
      // _initSpellingItems();
    }

    _logger.i('[VocalSpellingCubit] Using vocabularies: ${_items!.length} items');
    _logger.d('[VocalSpellingCubit] First vocab: ${_items.first.word}');

    // Simulate loading delay for smooth UX
    Future.delayed(const Duration(milliseconds: 300), () {
      emit(
        VocalSpellingAnswering(
          items: _items,
          currentIndex: 0,
          userInput: '',
          showHint: false,
          isChecking: false,
          results: List.generate(
            _items.length,
            (index) => SpellingResult(isCorrect: false, userAnswer: ''),
          ),
        ),
      );
    });
  }

  /// Update user input
  void updateInput(String value) {
    if (state is! VocalSpellingAnswering) return;

    final currentState = state as VocalSpellingAnswering;
    emit(
      currentState.copyWith(userInput: value),
    );
  }

  /// Toggle hint display
  void toggleHint() {
    if (state is! VocalSpellingAnswering) return;

    final currentState = state as VocalSpellingAnswering;
    emit(
      currentState.copyWith(showHint: !currentState.showHint),
    );
  }

  /// Add letter to input
  void addLetterToInput(String letter) {
    if (state is! VocalSpellingAnswering) return;

    final currentState = state as VocalSpellingAnswering;
    emit(
      currentState.copyWith(userInput: currentState.userInput + letter),
    );
  }

  /// Clear input
  void clearInput() {
    if (state is! VocalSpellingAnswering) return;

    final currentState = state as VocalSpellingAnswering;
    emit(
      currentState.copyWith(userInput: ''),
    );
  }

  /// Submit answer and move to next item
  void submitAnswer() {
    if (state is! VocalSpellingAnswering) return;

    final currentState = state as VocalSpellingAnswering;

    if (currentState.userInput.isEmpty || currentState.isChecking) return;

    final currentItem = currentState.items[currentState.currentIndex];
    final userAnswer = currentState.userInput.trim().toLowerCase();
    final isCorrect = userAnswer == currentItem.word.toLowerCase();

    // Save result
    final newResults = [...currentState.results];
    newResults[currentState.currentIndex] = SpellingResult(
      isCorrect: isCorrect,
      userAnswer: currentState.userInput.trim(),
    );

    // Show checking state
    emit(currentState.copyWith(isChecking: true));

    // Delay for UX - show feedback
    Future.delayed(const Duration(milliseconds: 500), () {
      if (currentState.currentIndex < currentState.items.length - 1) {
        // Move to next item
        emit(
          VocalSpellingAnswering(
            items: currentState.items,
            currentIndex: currentState.currentIndex + 1,
            userInput: '',
            showHint: false,
            isChecking: false,
            results: newResults,
          ),
        );
      } else {
        // All items completed
        final correctCount = newResults.where((r) => r.isCorrect).length;
        final accuracy =
            (correctCount / currentState.items.length * 100).round();

        emit(
          VocalSpellingCompleted(
            items: currentState.items,
            results: newResults,
            correctCount: correctCount,
            accuracy: accuracy,
          ),
        );
      }
    });
  }

}

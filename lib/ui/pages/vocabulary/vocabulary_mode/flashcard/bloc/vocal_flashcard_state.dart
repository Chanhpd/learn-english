part of 'vocal_flashcard_cubit.dart';

enum FlashcardMode {
  wordFirst, // Chế độ từ trước (show word first)
  meaningFirst, // Chế độ nghĩa trước (show meaning first)
}

abstract class VocalFlashcardState {
  const VocalFlashcardState();
}

class VocalFlashcardInitial extends VocalFlashcardState {
  const VocalFlashcardInitial();
}

class VocalFlashcardLoading extends VocalFlashcardState {
  const VocalFlashcardLoading();
}

class VocalFlashcardModeSelection extends VocalFlashcardState {
  const VocalFlashcardModeSelection();
}

class VocalFlashcardLearning extends VocalFlashcardState {
  final List<Vocabulary> flashcards;
  final int currentIndex;
  final FlashcardMode mode;
  final List<bool?> answers; // null = not answered, true = correct, false = wrong
  final int correctCount;
  final int wrongCount;

  const VocalFlashcardLearning({
    required this.flashcards,
    required this.currentIndex,
    required this.mode,
    required this.answers,
    required this.correctCount,
    required this.wrongCount,
  });

  VocalFlashcardLearning copyWith({
    List<Vocabulary>? flashcards,
    int? currentIndex,
    FlashcardMode? mode,
    List<bool?>? answers,
    int? correctCount,
    int? wrongCount,
  }) {
    return VocalFlashcardLearning(
      flashcards: flashcards ?? this.flashcards,
      currentIndex: currentIndex ?? this.currentIndex,
      mode: mode ?? this.mode,
      answers: answers ?? this.answers,
      correctCount: correctCount ?? this.correctCount,
      wrongCount: wrongCount ?? this.wrongCount,
    );
  }
}

class VocalFlashcardCompleted extends VocalFlashcardState {
  final List<Vocabulary> flashcards;
  final List<bool?> answers;
  final int correctCount;
  final int wrongCount;
  final int accuracy;

  const VocalFlashcardCompleted({
    required this.flashcards,
    required this.answers,
    required this.correctCount,
    required this.wrongCount,
    required this.accuracy,
  });
}

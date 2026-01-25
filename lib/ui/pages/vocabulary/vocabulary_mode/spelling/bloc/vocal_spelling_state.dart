part of 'vocal_spelling_cubit.dart';

class SpellingResult {
  final bool isCorrect;
  final String userAnswer;

  SpellingResult({
    required this.isCorrect,
    required this.userAnswer,
  });
}

abstract class VocalSpellingState {
  const VocalSpellingState();
}

class VocalSpellingInitial extends VocalSpellingState {
  const VocalSpellingInitial();
}

class VocalSpellingLoading extends VocalSpellingState {
  const VocalSpellingLoading();
}

class VocalSpellingAnswering extends VocalSpellingState {
  final List<Vocabulary> items;
  final int currentIndex;
  final String userInput;
  final bool showHint;
  final bool isChecking;
  final List<SpellingResult> results;

  const VocalSpellingAnswering({
    required this.items,
    required this.currentIndex,
    required this.userInput,
    required this.showHint,
    required this.isChecking,
    required this.results,
  });

  VocalSpellingAnswering copyWith({
    List<Vocabulary>? items,
    int? currentIndex,
    String? userInput,
    bool? showHint,
    bool? isChecking,
    List<SpellingResult>? results,
  }) {
    return VocalSpellingAnswering(
      items: items ?? this.items,
      currentIndex: currentIndex ?? this.currentIndex,
      userInput: userInput ?? this.userInput,
      showHint: showHint ?? this.showHint,
      isChecking: isChecking ?? this.isChecking,
      results: results ?? this.results,
    );
  }
}

class VocalSpellingCompleted extends VocalSpellingState {
  final List<Vocabulary> items;
  final List<SpellingResult> results;
  final int correctCount;
  final int accuracy;

  const VocalSpellingCompleted({
    required this.items,
    required this.results,
    required this.correctCount,
    required this.accuracy,
  });
}

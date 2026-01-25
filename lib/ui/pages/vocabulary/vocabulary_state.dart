import 'package:equatable/equatable.dart';
import '../../../models/entities/Word.dart';

abstract class VocabularyState extends Equatable {
  const VocabularyState();
}

class VocabularyInitial extends VocabularyState {
  const VocabularyInitial();

  @override
  List<Object> get props => [];
}

class VocabularyLoading extends VocabularyState {
  const VocabularyLoading();

  @override
  List<Object> get props => [];
}

class VocabularyLoaded extends VocabularyState {
  final List<Word> words;
  final String? message;

  const VocabularyLoaded({
    required this.words,
    this.message,
  });

  @override
  List<Object?> get props => [words, message];

  VocabularyLoaded copyWith({
    List<Word>? words,
    String? message,
  }) {
    return VocabularyLoaded(
      words: words ?? this.words,
      message: message ?? this.message,
    );
  }
}

class VocabularyError extends VocabularyState {
  final String message;
  final String? errorCode;

  const VocabularyError({
    required this.message,
    this.errorCode,
  });

  @override
  List<Object?> get props => [message, errorCode];
}

class VocabularySearchLoading extends VocabularyState {
  const VocabularySearchLoading();

  @override
  List<Object> get props => [];
}

class VocabularySearchLoaded extends VocabularyState {
  final List<Word> searchResults;
  final String query;

  const VocabularySearchLoaded({
    required this.searchResults,
    required this.query,
  });

  @override
  List<Object> get props => [searchResults, query];
}

class WordDetailLoading extends VocabularyState {
  const WordDetailLoading();

  @override
  List<Object> get props => [];
}

class WordDetailLoaded extends VocabularyState {
  final Word word;

  const WordDetailLoaded({required this.word});

  @override
  List<Object> get props => [word];
}

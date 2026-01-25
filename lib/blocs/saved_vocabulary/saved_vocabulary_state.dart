import 'package:equatable/equatable.dart';
import '../../models/entities/saved_vocabulary.dart';
import '../../models/entities/progress_statistics.dart';

/// Saved Vocabulary states
abstract class SavedVocabularyState extends Equatable {
  const SavedVocabularyState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class SavedVocabularyInitial extends SavedVocabularyState {
  const SavedVocabularyInitial();
}

/// Loading state
class SavedVocabularyLoading extends SavedVocabularyState {
  const SavedVocabularyLoading();
}

/// Saved vocabularies loaded
class SavedVocabulariesLoaded extends SavedVocabularyState {
  final List<SavedVocabulary> savedList;

  const SavedVocabulariesLoaded({required this.savedList});

  @override
  List<Object?> get props => [savedList];
}

/// Vocabulary saved successfully
class VocabularySaved extends SavedVocabularyState {
  final SavedVocabulary savedVocabulary;
  final String message;

  const VocabularySaved({
    required this.savedVocabulary,
    required this.message,
  });

  @override
  List<Object?> get props => [savedVocabulary, message];
}

/// Bulk save result
class BulkSaveCompleted extends SavedVocabularyState {
  final int savedCount;
  final int alreadySavedCount;

  const BulkSaveCompleted({
    required this.savedCount,
    required this.alreadySavedCount,
  });

  @override
  List<Object?> get props => [savedCount, alreadySavedCount];
}

/// Notes updated
class NotesUpdated extends SavedVocabularyState {
  final String message;

  const NotesUpdated({required this.message});

  @override
  List<Object?> get props => [message];
}

/// Marked as reviewed
class MarkedAsReviewed extends SavedVocabularyState {
  final int reviewCount;
  final String message;

  const MarkedAsReviewed({
    required this.reviewCount,
    required this.message,
  });

  @override
  List<Object?> get props => [reviewCount, message];
}

/// Vocabulary removed
class VocabularyRemoved extends SavedVocabularyState {
  final String message;

  const VocabularyRemoved({required this.message});

  @override
  List<Object?> get props => [message];
}

/// Statistics loaded
class SavedStatisticsLoaded extends SavedVocabularyState {
  final SavedVocabularyStatistics statistics;

  const SavedStatisticsLoaded({required this.statistics});

  @override
  List<Object?> get props => [statistics];
}

/// Error state
class SavedVocabularyError extends SavedVocabularyState {
  final String message;

  const SavedVocabularyError({required this.message});

  @override
  List<Object?> get props => [message];
}

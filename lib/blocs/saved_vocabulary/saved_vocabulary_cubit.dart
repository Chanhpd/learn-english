import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repositories/user_progress_repository.dart';
import 'saved_vocabulary_state.dart';

/// Saved Vocabulary Cubit - manages saved vocabularies
class SavedVocabularyCubit extends Cubit<SavedVocabularyState> {
  final UserProgressRepository _progressRepository;

  SavedVocabularyCubit({required UserProgressRepository progressRepository})
      : _progressRepository = progressRepository,
        super(const SavedVocabularyInitial());

  /// Load all saved vocabularies
  Future<void> loadSavedVocabularies({
    int? topicId,
    bool? needReview,
    int? recentDays,
    int? perPage,
  }) async {
    emit(const SavedVocabularyLoading());

    try {
      final savedList = await _progressRepository.getSavedVocabularies(
        topicId: topicId,
        needReview: needReview,
        recentDays: recentDays,
        perPage: perPage,
      );

      emit(SavedVocabulariesLoaded(savedList: savedList));
    } catch (e) {
      emit(SavedVocabularyError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Load words that need review (not reviewed in 3+ days)
  Future<void> loadWordsNeedingReview() async {
    await loadSavedVocabularies(needReview: true);
  }

  /// Load recently saved words
  Future<void> loadRecentlySaved({int days = 7}) async {
    await loadSavedVocabularies(recentDays: days);
  }

  /// Load saved words by topic
  Future<void> loadByTopic(int topicId) async {
    await loadSavedVocabularies(topicId: topicId);
  }

  /// Save a vocabulary
  Future<void> saveVocabulary({
    required int vocabularyId,
    String? notes,
  }) async {
    try {
      final saved = await _progressRepository.saveVocabulary(
        vocabularyId: vocabularyId,
        notes: notes,
      );

      emit(VocabularySaved(
        savedVocabulary: saved,
        message: 'Vocabulary saved successfully',
      ));

      // Auto reload list after saving
      await loadSavedVocabularies();
    } catch (e) {
      final errorMessage = _parseErrorMessage(e.toString());
      
      // Check if already saved
      if (errorMessage.contains('already saved')) {
        emit(SavedVocabularyError(message: 'This word is already in your saved list'));
      } else {
        emit(SavedVocabularyError(message: errorMessage));
      }
    }
  }

  /// Bulk save vocabularies
  Future<void> bulkSaveVocabularies(List<int> vocabularyIds) async {
    if (vocabularyIds.isEmpty) {
      emit(const SavedVocabularyError(message: 'No vocabularies to save'));
      return;
    }

    emit(const SavedVocabularyLoading());

    try {
      final result = await _progressRepository.bulkSaveVocabularies(vocabularyIds);

      emit(BulkSaveCompleted(
        savedCount: result['saved_count'] as int? ?? 0,
        alreadySavedCount: result['already_saved_count'] as int? ?? 0,
      ));

      // Reload list
      await loadSavedVocabularies();
    } catch (e) {
      emit(SavedVocabularyError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Update notes for saved vocabulary
  Future<void> updateNotes({
    required int savedId,
    required String notes,
  }) async {
    try {
      await _progressRepository.updateSavedNotes(
        savedId: savedId,
        notes: notes,
      );

      emit(const NotesUpdated(message: 'Notes updated successfully'));

      // Reload list to reflect changes
      await loadSavedVocabularies();
    } catch (e) {
      emit(SavedVocabularyError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Mark vocabulary as reviewed
  Future<void> markAsReviewed(int savedId) async {
    try {
      await _progressRepository.markAsReviewed(savedId);

      emit(const MarkedAsReviewed(
        reviewCount: 0, // Will be updated after reload
        message: 'Marked as reviewed',
      ));

      // Reload list
      await loadSavedVocabularies();
    } catch (e) {
      emit(SavedVocabularyError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Remove vocabulary from saved list
  Future<void> removeSavedVocabulary(int savedId) async {
    try {
      await _progressRepository.removeSavedVocabulary(savedId);

      emit(const VocabularyRemoved(message: 'Vocabulary removed from saved list'));

      // Reload list
      await loadSavedVocabularies();
    } catch (e) {
      emit(SavedVocabularyError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Load saved vocabulary statistics
  Future<void> loadStatistics() async {
    emit(const SavedVocabularyLoading());

    try {
      final statistics = await _progressRepository.getSavedStatistics();
      emit(SavedStatisticsLoaded(statistics: statistics));
    } catch (e) {
      emit(SavedVocabularyError(message: _parseErrorMessage(e.toString())));
    }
  }

  /// Parse error message
  String _parseErrorMessage(String error) {
    if (error.contains('Exception:')) {
      return error.replaceAll('Exception:', '').trim();
    }
    return error;
  }
}

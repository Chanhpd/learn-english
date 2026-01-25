import '../models/entities/user_topic_progress.dart';
import '../models/entities/saved_vocabulary.dart';
import '../models/entities/progress_statistics.dart';

/// User Progress Repository Interface
abstract class UserProgressRepository {
  /// Get all user progress
  Future<List<UserTopicProgress>> getAllProgress();

  /// Get progress for specific topic (auto-create if not exists)
  Future<UserTopicProgress> getTopicProgress(int topicId);

  /// Update topic progress (increment/decrement/reset)
  Future<void> updateTopicProgress({
    required int topicId,
    required String action,
    int? vocabularyId,
  });

  /// Get user learning statistics
  Future<ProgressStatistics> getStatistics();

  /// Get progress by HSK level
  Future<List<Map<String, dynamic>>> getProgressByLevel(String level);

  /// Get all saved vocabularies
  Future<List<SavedVocabulary>> getSavedVocabularies({
    int? topicId,
    bool? needReview,
    int? recentDays,
    int? perPage,
  });

  /// Save a vocabulary
  Future<SavedVocabulary> saveVocabulary({
    required int vocabularyId,
    String? notes,
  });

  /// Bulk save vocabularies
  Future<Map<String, dynamic>> bulkSaveVocabularies(List<int> vocabularyIds);

  /// Update saved vocabulary notes
  Future<void> updateSavedNotes({
    required int savedId,
    required String notes,
  });

  /// Mark vocabulary as reviewed
  Future<void> markAsReviewed(int savedId);

  /// Remove saved vocabulary
  Future<void> removeSavedVocabulary(int savedId);

  /// Get saved vocabulary statistics
  Future<SavedVocabularyStatistics> getSavedStatistics();
}

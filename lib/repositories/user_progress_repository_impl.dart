import '../models/entities/user_topic_progress.dart';
import '../models/entities/saved_vocabulary.dart';
import '../models/entities/progress_statistics.dart';
import '../service/user_progress_service.dart';
import '../service/storage_service.dart';
import '../utils/logger.dart';
import 'user_progress_repository.dart';

final _logger = MyLogger();

/// User Progress Repository Implementation
class UserProgressRepositoryImpl implements UserProgressRepository {
  final UserProgressService _progressService;
  final StorageService _storageService;

  UserProgressRepositoryImpl({
    required UserProgressService progressService,
    required StorageService storageService,
  })  : _progressService = progressService,
        _storageService = storageService;

  String? _getToken() {
    final token = _storageService.getToken();
    if (token == null) {
      _logger.e('[UserProgressRepository] No token found. User not authenticated.');
      throw Exception('Unauthenticated. Please login first.');
    }
    _logger.d('[UserProgressRepository] Token found: ${token.substring(0, 20)}...');
    return token;
  }

  @override
  Future<List<UserTopicProgress>> getAllProgress() async {
    try {
      final token = _getToken();
      final response = await _progressService.getAllProgress(token!);

      if (!response.success) {
        throw Exception(response.message);
      }

      return response.data ?? [];
    } catch (e) {
      throw Exception('Failed to load progress: ${e.toString()}');
    }
  }

  @override
  Future<UserTopicProgress> getTopicProgress(int topicId) async {
    try {
      final token = _getToken();
      final response = await _progressService.getTopicProgress(token!, topicId);

      if (!response.success || response.data == null) {
        throw Exception(response.message);
      }

      return response.data!;
    } catch (e) {
      throw Exception('Failed to load topic progress: ${e.toString()}');
    }
  }

  @override
  Future<void> updateTopicProgress({
    required int topicId,
    required String action,
    int? vocabularyId,
  }) async {
    try {
      final token = _getToken();
      final response = await _progressService.updateTopicProgress(
        token: token!,
        topicId: topicId,
        action: action,
        vocabularyId: vocabularyId,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to update progress: ${e.toString()}');
    }
  }

  @override
  Future<ProgressStatistics> getStatistics() async {
    try {
      final token = _getToken();
      final response = await _progressService.getStatistics(token!);

      if (!response.success || response.data == null) {
        throw Exception(response.message);
      }

      return response.data!;
    } catch (e) {
      throw Exception('Failed to load statistics: ${e.toString()}');
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getProgressByLevel(String level) async {
    try {
      final token = _getToken();
      final response = await _progressService.getProgressByLevel(token!, level);

      if (!response.success) {
        throw Exception(response.message);
      }

      return response.data ?? [];
    } catch (e) {
      throw Exception('Failed to load progress by level: ${e.toString()}');
    }
  }

  @override
  Future<List<SavedVocabulary>> getSavedVocabularies({
    int? topicId,
    bool? needReview,
    int? recentDays,
    int? perPage,
  }) async {
    try {
      _logger.i('[UserProgressRepository] Getting saved vocabularies...');
      final token = _getToken();
      final response = await _progressService.getSavedVocabularies(
        token: token!,
        topicId: topicId,
        needReview: needReview,
        recentDays: recentDays,
        perPage: perPage,
      );

      if (!response.success) {
        _logger.e('[UserProgressRepository] Failed to get saved vocabularies: ${response.message}');
        throw Exception(response.message);
      }

      _logger.i('[UserProgressRepository] Loaded ${response.data?.length ?? 0} saved vocabularies');
      return response.data ?? [];
    } catch (e) {
      _logger.e('[UserProgressRepository] Error: ${e.toString()}');
      throw Exception('Failed to load saved vocabularies: ${e.toString()}');
    }
  }

  @override
  Future<SavedVocabulary> saveVocabulary({
    required int vocabularyId,
    String? notes,
  }) async {
    try {
      final token = _getToken();
      final response = await _progressService.saveVocabulary(
        token: token!,
        vocabularyId: vocabularyId,
        notes: notes,
      );

      if (!response.success || response.data == null) {
        throw Exception(response.message);
      }

      return response.data!;
    } catch (e) {
      throw Exception('Failed to save vocabulary: ${e.toString()}');
    }
  }

  @override
  Future<Map<String, dynamic>> bulkSaveVocabularies(List<int> vocabularyIds) async {
    try {
      final token = _getToken();
      final response = await _progressService.bulkSaveVocabularies(
        token: token!,
        vocabularyIds: vocabularyIds,
      );

      if (!response.success || response.data == null) {
        throw Exception(response.message);
      }

      return response.data!;
    } catch (e) {
      throw Exception('Failed to bulk save vocabularies: ${e.toString()}');
    }
  }

  @override
  Future<void> updateSavedNotes({
    required int savedId,
    required String notes,
  }) async {
    try {
      final token = _getToken();
      final response = await _progressService.updateSavedNotes(
        token: token!,
        savedId: savedId,
        notes: notes,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to update notes: ${e.toString()}');
    }
  }

  @override
  Future<void> markAsReviewed(int savedId) async {
    try {
      final token = _getToken();
      final response = await _progressService.markAsReviewed(
        token: token!,
        savedId: savedId,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to mark as reviewed: ${e.toString()}');
    }
  }

  @override
  Future<void> removeSavedVocabulary(int savedId) async {
    try {
      final token = _getToken();
      final response = await _progressService.removeSavedVocabulary(
        token: token!,
        savedId: savedId,
      );

      if (!response.success) {
        throw Exception(response.message);
      }
    } catch (e) {
      throw Exception('Failed to remove vocabulary: ${e.toString()}');
    }
  }

  @override
  Future<SavedVocabularyStatistics> getSavedStatistics() async {
    try {
      final token = _getToken();
      final response = await _progressService.getSavedStatistics(token!);

      if (!response.success || response.data == null) {
        throw Exception(response.message);
      }

      return response.data!;
    } catch (e) {
      throw Exception('Failed to load saved statistics: ${e.toString()}');
    }
  }
}

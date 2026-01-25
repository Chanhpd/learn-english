import 'dart:convert';
import 'package:http/http.dart' as http;
import '../commons/app_constrant.dart';
import '../models/entities/user_topic_progress.dart';
import '../models/entities/saved_vocabulary.dart';
import '../models/entities/progress_statistics.dart';
import '../models/response/api_response.dart';

/// User Progress Service - handles all learning progress API calls
class UserProgressService {
  final http.Client _client;

  UserProgressService({http.Client? client}) : _client = client ?? http.Client();

  /// Get all user progress
  /// 
  /// Endpoint: GET /api/progress
  Future<ApiResponse<List<UserTopicProgress>>> getAllProgress(String token) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/progress');
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final progressList = (data['data'] as List)
            .map((item) => UserTopicProgress.fromJson(item as Map<String, dynamic>))
            .toList();
        
        return ApiResponse(
          success: true,
          message: 'Success',
          data: progressList,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to load progress',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get progress for specific topic
  /// 
  /// Endpoint: GET /api/progress/topic/{topicId}
  Future<ApiResponse<UserTopicProgress>> getTopicProgress(String token, int topicId) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/progress/topic/$topicId');
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final progress = UserTopicProgress.fromJson(data['data'] as Map<String, dynamic>);
        
        return ApiResponse(
          success: true,
          message: 'Success',
          data: progress,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to load progress',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Update topic progress
  /// 
  /// Endpoint: PUT /api/progress/topic/{topicId}
  /// Actions: increment, decrement, reset
  Future<ApiResponse<Map<String, dynamic>>> updateTopicProgress({
    required String token,
    required int topicId,
    required String action,
    int? vocabularyId,
  }) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/progress/topic/$topicId');
      
      final body = <String, dynamic>{
        'action': action,
      };
      
      if (vocabularyId != null) {
        body['vocabulary_id'] = vocabularyId;
      }

      final response = await _client.put(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return ApiResponse(
          success: true,
          message: data['message'] ?? 'Progress updated successfully',
          data: data['data'] as Map<String, dynamic>,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to update progress',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get user learning statistics
  /// 
  /// Endpoint: GET /api/progress/statistics
  Future<ApiResponse<ProgressStatistics>> getStatistics(String token) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/progress/statistics');
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final stats = ProgressStatistics.fromJson(data['data'] as Map<String, dynamic>);
        
        return ApiResponse(
          success: true,
          message: 'Success',
          data: stats,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to load statistics',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get progress by HSK level
  /// 
  /// Endpoint: GET /api/progress/level/{level}
  Future<ApiResponse<List<Map<String, dynamic>>>> getProgressByLevel(
    String token,
    String level,
  ) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/progress/level/${level.toLowerCase()}');
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final progressList = (data['data'] as List)
            .map((item) => item as Map<String, dynamic>)
            .toList();
        
        return ApiResponse(
          success: true,
          message: 'Success',
          data: progressList,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to load progress',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get all saved vocabularies
  /// 
  /// Endpoint: GET /api/saved-vocabularies
  Future<ApiResponse<List<SavedVocabulary>>> getSavedVocabularies({
    required String token,
    int? topicId,
    bool? needReview,
    int? recentDays,
    int? perPage,
  }) async {
    try {
      final queryParams = <String, String>{};
      
      if (topicId != null) queryParams['topic_id'] = topicId.toString();
      if (needReview != null) queryParams['need_review'] = needReview.toString();
      if (recentDays != null) queryParams['recent_days'] = recentDays.toString();
      if (perPage != null) queryParams['per_page'] = perPage.toString();

      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies')
          .replace(queryParameters: queryParams);
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final savedList = (data['data'] as List)
            .map((item) => SavedVocabulary.fromJson(item as Map<String, dynamic>))
            .toList();
        
        return ApiResponse(
          success: true,
          message: 'Success',
          data: savedList,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to load saved vocabularies',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Save a vocabulary
  /// 
  /// Endpoint: POST /api/saved-vocabularies
  Future<ApiResponse<SavedVocabulary>> saveVocabulary({
    required String token,
    required int vocabularyId,
    String? notes,
  }) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies');
      
      final body = <String, dynamic>{
        'vocabulary_id': vocabularyId,
      };
      
      if (notes != null && notes.isNotEmpty) {
        body['notes'] = notes;
      }

      final response = await _client.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(body),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 201 || response.statusCode == 200) {
        final saved = SavedVocabulary.fromJson(data['data'] as Map<String, dynamic>);
        
        return ApiResponse(
          success: true,
          message: data['message'] ?? 'Vocabulary saved successfully',
          data: saved,
        );
      } else if (response.statusCode == 409) {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Vocabulary already saved',
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to save vocabulary',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Bulk save vocabularies
  /// 
  /// Endpoint: POST /api/saved-vocabularies/bulk
  Future<ApiResponse<Map<String, dynamic>>> bulkSaveVocabularies({
    required String token,
    required List<int> vocabularyIds,
  }) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies/bulk');
      
      final response = await _client.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'vocabulary_ids': vocabularyIds,
        }),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 201 || response.statusCode == 200) {
        return ApiResponse(
          success: true,
          message: data['message'] ?? 'Vocabularies saved successfully',
          data: data['data'] as Map<String, dynamic>,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to save vocabularies',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Update saved vocabulary notes
  /// 
  /// Endpoint: PUT /api/saved-vocabularies/{id}
  Future<ApiResponse<Map<String, dynamic>>> updateSavedNotes({
    required String token,
    required int savedId,
    required String notes,
  }) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies/$savedId');
      
      final response = await _client.put(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          'notes': notes,
        }),
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return ApiResponse(
          success: true,
          message: data['message'] ?? 'Notes updated successfully',
          data: data['data'] as Map<String, dynamic>,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to update notes',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Mark as reviewed
  /// 
  /// Endpoint: POST /api/saved-vocabularies/{id}/review
  Future<ApiResponse<Map<String, dynamic>>> markAsReviewed({
    required String token,
    required int savedId,
  }) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies/$savedId/review');
      
      final response = await _client.post(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return ApiResponse(
          success: true,
          message: data['message'] ?? 'Marked as reviewed',
          data: data['data'] as Map<String, dynamic>,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to mark as reviewed',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Remove saved vocabulary
  /// 
  /// Endpoint: DELETE /api/saved-vocabularies/{id}
  Future<ApiResponse<void>> removeSavedVocabulary({
    required String token,
    required int savedId,
  }) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies/$savedId');
      
      final response = await _client.delete(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        return ApiResponse(
          success: true,
          message: data['message'] ?? 'Vocabulary removed from saved list',
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to remove vocabulary',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Get saved vocabulary statistics
  /// 
  /// Endpoint: GET /api/saved-vocabularies/statistics
  Future<ApiResponse<SavedVocabularyStatistics>> getSavedStatistics(String token) async {
    try {
      final url = Uri.parse('${AppConstant.ipApiUrl}api/saved-vocabularies/statistics');
      
      final response = await _client.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
        },
      );

      final data = jsonDecode(response.body) as Map<String, dynamic>;

      if (response.statusCode == 200) {
        final stats = SavedVocabularyStatistics.fromJson(data['data'] as Map<String, dynamic>);
        
        return ApiResponse(
          success: true,
          message: 'Success',
          data: stats,
        );
      } else {
        return ApiResponse(
          success: false,
          message: data['message'] ?? 'Failed to load statistics',
        );
      }
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Network error: ${e.toString()}',
      );
    }
  }

  /// Dispose resources
  void dispose() {
    _client.close();
  }
}

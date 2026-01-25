import '../models/api/vocabulary_response.dart';
import '../models/entities/Word.dart';
import '../repositories/vocabulary_repository.dart';
import 'database_service.dart';

class VocabularySqliteService implements VocabularyRepository {
  static const String _tableName = 'vocabulary';

  @override
  Future<VocabularyResponse> getRandomVocabularies({int? count}) async {
    try {
      final db = await DatabaseService.database;
      final limit = count ?? 20;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        orderBy: 'RANDOM()',
        limit: limit,
      );

      final List<Word> words = maps.map((map) => Word.fromJson(map)).toList();

      return VocabularyResponse(
        success: true,
        message: "Random vocabularies retrieved successfully",
        data: words,
      );
    } catch (e) {
      return VocabularyResponse(
        success: false,
        message: "Failed to get random vocabularies: ${e.toString()}",
        data: [],
      );
    }
  }

  @override
  Future<VocabularyResponse> getVocabulariesByLevel(int level) async {
    try {
      final db = await DatabaseService.database;
      
      // Convert level number to level string (1 -> A1, 2 -> A2, etc.)
      String levelStr;
      switch (level) {
        case 1:
          levelStr = 'A1';
          break;
        case 2:
          levelStr = 'A2';
          break;
        case 3:
          levelStr = 'B1';
          break;
        case 4:
          levelStr = 'B2';
          break;
        case 5:
          levelStr = 'C1';
          break;
        default:
          levelStr = 'A1';
      }
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        where: 'level = ?',
        whereArgs: [levelStr],
        orderBy: 'word ASC',
      );

      final List<Word> words = maps.map((map) => Word.fromJson(map)).toList();

      return VocabularyResponse(
        success: true,
        message: "Level $levelStr vocabularies retrieved successfully",
        data: words,
      );
    } catch (e) {
      return VocabularyResponse(
        success: false,
        message: "Failed to get vocabularies by level: ${e.toString()}",
        data: [],
      );
    }
  }

  @override
  Future<VocabularyResponse> searchVocabularies(String query) async {
    try {
      final db = await DatabaseService.database;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        where: '''
          word LIKE ? OR 
          meaning LIKE ? OR 
          meaning_vi LIKE ? OR
          meaning_zh LIKE ? OR
          meaning_es LIKE ? OR
          meaning_ru LIKE ? OR
          meaning_ja LIKE ? OR
          example_sentence LIKE ?
        ''',
        whereArgs: List.filled(8, '%$query%'),
        orderBy: 'word ASC',
      );

      final List<Word> words = maps.map((map) => Word.fromJson(map)).toList();

      return VocabularyResponse(
        success: true,
        message: "Search results for '$query'",
        data: words,
      );
    } catch (e) {
      return VocabularyResponse(
        success: false,
        message: "Failed to search vocabularies: ${e.toString()}",
        data: [],
      );
    }
  }

  @override
  Future<Word> getWordById(int wordId) async {
    try {
      final db = await DatabaseService.database;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        where: 'id = ?',
        whereArgs: [wordId],
        limit: 1,
      );

      if (maps.isNotEmpty) {
        return Word.fromJson(maps.first);
      } else {
        throw Exception('Word not found');
      }
    } catch (e) {
      throw Exception("Failed to get word by ID: ${e.toString()}");
    }
  }

  // Thêm method để lấy từ vựng theo chủ đề
  Future<VocabularyResponse> getVocabulariesByTopic(String topic) async {
    try {
      final db = await DatabaseService.database;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        where: 'topic = ?',
        whereArgs: [topic],
        orderBy: 'word ASC',
      );

      final List<Word> words = maps.map((map) => Word.fromJson(map)).toList();

      return VocabularyResponse(
        success: true,
        message: "Vocabularies for topic '$topic' retrieved successfully",
        data: words,
      );
    } catch (e) {
      return VocabularyResponse(
        success: false,
        message: "Failed to get vocabularies by topic: ${e.toString()}",
        data: [],
      );
    }
  }

  // Thêm method để lấy từ vựng yêu thích
  Future<VocabularyResponse> getFavoriteVocabularies() async {
    try {
      final db = await DatabaseService.database;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        where: 'is_favorite = 1',
        orderBy: 'word ASC',
      );

      final List<Word> words = maps.map((map) => Word.fromJson(map)).toList();

      return VocabularyResponse(
        success: true,
        message: "Favorite vocabularies retrieved successfully",
        data: words,
      );
    } catch (e) {
      return VocabularyResponse(
        success: false,
        message: "Failed to get favorite vocabularies: ${e.toString()}",
        data: [],
      );
    }
  }

  // Thêm/xóa từ yêu thích
  Future<bool> toggleFavorite(int wordId) async {
    try {
      final db = await DatabaseService.database;
      
      // Get current favorite status
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        columns: ['is_favorite'],
        where: 'id = ?',
        whereArgs: [wordId],
        limit: 1,
      );

      if (maps.isNotEmpty) {
        final currentFavorite = maps.first['is_favorite'] as int;
        final newFavorite = currentFavorite == 1 ? 0 : 1;
        
        await db.update(
          _tableName,
          {'is_favorite': newFavorite},
          where: 'id = ?',
          whereArgs: [wordId],
        );
        
        return newFavorite == 1;
      } else {
        throw Exception('Word not found');
      }
    } catch (e) {
      throw Exception("Failed to toggle favorite: ${e.toString()}");
    }
  }

  // Cập nhật review count và last reviewed
  Future<void> updateReviewData(int wordId) async {
    try {
      final db = await DatabaseService.database;
      
      await db.update(
        _tableName,
        {
          'review_count': '(review_count + 1)',
          'last_reviewed': DateTime.now().toIso8601String(),
        },
        where: 'id = ?',
        whereArgs: [wordId],
      );
    } catch (e) {
      throw Exception("Failed to update review data: ${e.toString()}");
    }
  }

  // Lấy danh sách các levels có sẵn
  Future<List<String>> getAvailableLevels() async {
    try {
      final db = await DatabaseService.database;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        columns: ['level'],
        distinct: true,
        where: 'level IS NOT NULL',
        orderBy: 'level ASC',
      );

      return maps.map((map) => map['level'] as String).toList();
    } catch (e) {
      throw Exception("Failed to get available levels: ${e.toString()}");
    }
  }

  // Lấy danh sách các topics có sẵn
  Future<List<String>> getAvailableTopics() async {
    try {
      final db = await DatabaseService.database;
      
      final List<Map<String, dynamic>> maps = await db.query(
        _tableName,
        columns: ['topic'],
        distinct: true,
        where: 'topic IS NOT NULL',
        orderBy: 'topic ASC',
      );

      return maps.map((map) => map['topic'] as String).toList();
    } catch (e) {
      throw Exception("Failed to get available topics: ${e.toString()}");
    }
  }
}
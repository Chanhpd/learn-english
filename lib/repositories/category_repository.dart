import '../models/entities/hsk_level_entity.dart';
import '../models/entities/topic_entity.dart';

/// Repository interface cho Category operations
/// Tuân theo Dependency Inversion Principle - high-level module phụ thuộc vào abstraction
abstract class CategoryRepository {
  /// Lấy danh sách HSK levels (subcategories)
  /// 
  /// [categoryId] - ID của category cha (e.g., "690ca40d9394b6921b501245")
  /// Returns: List các HSK level entities
  /// Throws: Exception nếu có lỗi
  Future<List<HskLevelEntity>> getHskLevels(String categoryId);

  /// Lấy danh sách topics theo HSK level ID
  /// 
  /// [subcategoryId] - ID của subcategory/HSK level
  /// Returns: List các topic entities
  /// Throws: Exception nếu có lỗi
  Future<List<HskLevelEntity>> getTopicsByLevel(String subcategoryId);

  /// Lấy danh sách topics theo HSK level code (HSK1, HSK2, etc.)
  /// 
  /// [levelCode] - Code của HSK level (HSK1, HSK2, HSK3, HSK4, HSK5, HSK6)
  /// Returns: List các topic entities
  /// Throws: Exception nếu có lỗi
  Future<List<TopicEntity>> getTopicsByLevelCode(String levelCode);

  /// Lấy thông tin chi tiết một level
  /// 
  /// [levelId] - ID của level
  /// Returns: HskLevelEntity hoặc null nếu không tìm thấy
  Future<HskLevelEntity?> getLevelById(String levelId);
}

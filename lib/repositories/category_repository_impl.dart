import '../models/entities/hsk_level_entity.dart';
import '../models/entities/topic_entity.dart';
import '../service/category_api_service.dart';
import '../utils/logger.dart';
import 'category_repository.dart';


/// Implementation của CategoryRepository
/// Tuân theo Single Responsibility - chỉ transform data từ API sang Domain entities
class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryApiService _apiService;

  CategoryRepositoryImpl({
    required CategoryApiService apiService,
  }) : _apiService = apiService;

  @override
  Future<List<HskLevelEntity>> getHskLevels(String categoryId) async {
    try {
      final response = await _apiService.getSubcategories(categoryId);

      if (!response.success) {
        throw Exception('API returned success=false');
      }

      // Transform API response to domain entities
      final levels = response.data
          .where((item) => item.isActive) // Filter active items only
          .map((item) => HskLevelEntity.fromApi(
                id: item.id,
                categoryId: item.categoryId,
                name: item.name,
                nameZh: item.nameZh,
                description: item.description,
                parentId: item.parent,
                isActive: item.isActive,
                sortOrder: item.sortOrder,
              ))
          .toList();

      // Sort by sortOrder
      levels.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      return levels;
    } catch (e) {
      throw Exception('Failed to load HSK levels: ${e.toString()}');
    }
  }

  @override
  Future<List<HskLevelEntity>> getTopicsByLevel(String subcategoryId) async {
    try {
      final response = await _apiService.getTopicsBySubcategory(subcategoryId);

      if (!response.success) {
        throw Exception('API returned success=false');
      }

      // Transform API response to domain entities
      final topics = response.data
          .where((item) => item.isActive) // Filter active items only
          .map((item) => HskLevelEntity.fromApi(
                id: item.id,
                categoryId: item.categoryId,
                name: item.name,
                nameZh: item.nameZh,
                description: item.description,
                parentId: item.parent,
                isActive: item.isActive,
                sortOrder: item.sortOrder,
              ))
          .toList();

      // Sort by sortOrder
      topics.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      return topics;
    } catch (e) {
      throw Exception('Failed to load topics: ${e.toString()}');
    }
  }

  @override
  Future<HskLevelEntity?> getLevelById(String levelId) async {
    try {
      // Note: API doesn't have a specific endpoint for single level
      // This is a placeholder implementation
      // In a real scenario, you might need to cache levels or fetch parent category
      throw UnimplementedError(
        'getLevelById is not implemented. Consider caching levels in the cubit.',
      );
    } catch (e) {
      return null;
    }
  }

  @override
  Future<List<TopicEntity>> getTopicsByLevelCode(String levelCode) async {
    try {
      logger.i('[Repository] Loading topics for level: $levelCode');
      
      final response = await _apiService.getTopicsByLevel(levelCode);

      logger.d('[Repository] API Response - Success: ${response.success}');
      logger.d('[Repository] API Response - Data count: ${response.data.length}');

      if (!response.success) {
        logger.e('[Repository] API returned success=false');
        throw Exception('API returned success=false');
      }

      // Transform API response to domain entities
      final topics = response.data
          .where((item) {
            logger.d('[Repository] Topic: ${item.name} - Active: ${item.isActive}');
            return item.isActive;
          })
          .map((item) => TopicEntity.fromApi(
                id: item.id,
                name: item.name,
                nameZh: item.nameZh,
                description: item.description,
                imageUrl: item.imageUrl,
                isActive: item.isActive,
                sortOrder: item.sortOrder,
                createdAt: item.createdAt,
                updatedAt: item.updatedAt,
              ))
          .toList();

      // Sort by sortOrder
      topics.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      logger.i('[Repository] Transformed ${topics.length} topics');
      for (var topic in topics) {
        logger.d('   - ${topic.name} (${topic.nameZh})');
      }

      return topics;
    } catch (e) {
      logger.e('[Repository] Error: ${e.toString()}');
      throw Exception('Failed to load topics for level $levelCode: ${e.toString()}');
    }
  }
}

import '../models/entities/story.dart';
import '../models/response/story_response.dart';
import '../service/story_remote_data_source.dart';
import 'story_repository.dart';

/// Implementation của StoryRepository
/// Sử dụng StoryRemoteDataSource để lấy dữ liệu từ API
class StoryRepositoryImpl implements StoryRepository {
  final StoryRemoteDataSource _remoteDataSource;

  // Cache pagination metadata
  PaginationMeta? _lastMeta;

  StoryRepositoryImpl({
    StoryRemoteDataSource? remoteDataSource,
  }) : _remoteDataSource = remoteDataSource ?? StoryRemoteDataSource();

  @override
  Future<List<Story>> getStories({
    String? hskLevel,
    String? search,
    int perPage = 15,
    int page = 1,
  }) async {
    try {
      final response = await _remoteDataSource.getStories(
        hskLevel: hskLevel,
        search: search,
        perPage: perPage,
        page: page,
      );

      // Cache metadata
      _lastMeta = response.meta;

      // Convert DTOs to Entities
      return response.data.map((dto) => dto.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to get stories: ${e.toString()}');
    }
  }

  @override
  Future<Story> getStoryBySlug(String slug) async {
    try {
      final response = await _remoteDataSource.getStoryBySlug(slug);
      return response.data.toEntity();
    } catch (e) {
      throw Exception('Failed to get story: ${e.toString()}');
    }
  }

  @override
  Future<List<String>> getHskLevels() async {
    try {
      final response = await _remoteDataSource.getHskLevels();
      return response.data;
    } catch (e) {
      throw Exception('Failed to get HSK levels: ${e.toString()}');
    }
  }

  @override
  bool get hasMore => _lastMeta?.hasMore ?? false;

  @override
  int get currentPage => _lastMeta?.currentPage ?? 1;

  @override
  int get totalStories => _lastMeta?.total ?? 0;

  /// Dispose resources
  void dispose() {
    _remoteDataSource.dispose();
  }
}

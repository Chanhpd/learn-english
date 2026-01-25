import '../models/entities/story.dart';

/// Interface cho Story Repository (Domain Layer)
/// Định nghĩa các use cases liên quan đến Story
abstract class StoryRepository {
  /// Lấy danh sách stories với filters và pagination
  Future<List<Story>> getStories({
    String? hskLevel,
    String? search,
    int perPage = 15,
    int page = 1,
  });

  /// Lấy chi tiết một story theo slug
  Future<Story> getStoryBySlug(String slug);

  /// Lấy danh sách HSK levels có sẵn
  Future<List<String>> getHskLevels();

  /// Kiểm tra xem có trang tiếp theo không
  bool get hasMore;

  /// Lấy trang hiện tại
  int get currentPage;

  /// Lấy tổng số stories
  int get totalStories;
}

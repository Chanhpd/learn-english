import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/story_repository.dart';
import 'story_state.dart';

/// Cubit quản lý danh sách Stories
/// Hỗ trợ: pagination, filter theo HSK level, search
class StoryCubit extends Cubit<StoryState> {
  final StoryRepository _repository;

  // Cache filter states
  String? _currentHskLevel;
  String? _currentSearch;
  int _currentPage = 1;
  static const int _perPage = 15;

  StoryCubit({
    required StoryRepository repository,
  })  : _repository = repository,
        super(StoryInitial());

  /// Load stories lần đầu với filters
  Future<void> loadStories({
    String? hskLevel,
    String? search,
  }) async {
    try {
      emit(StoryLoading());

      // Reset và cache filters
      _currentHskLevel = hskLevel;
      _currentSearch = search;
      _currentPage = 1;

      final stories = await _repository.getStories(
        hskLevel: hskLevel,
        search: search,
        perPage: _perPage,
        page: _currentPage,
      );

      emit(StoryLoaded(
        stories: stories,
        currentPage: _currentPage,
        totalStories: _repository.totalStories,
        hasMore: _repository.hasMore,
        currentHskLevel: _currentHskLevel,
        currentSearch: _currentSearch,
      ));
    } catch (e) {
      emit(StoryError('Failed to load stories: ${e.toString()}'));
    }
  }

  /// Load more stories (pagination)
  Future<void> loadMoreStories() async {
    final currentState = state;
    if (currentState is! StoryLoaded || !currentState.hasMore) {
      return;
    }

    try {
      emit(StoryLoadingMore(
        currentStories: currentState.stories,
        currentPage: _currentPage,
      ));

      _currentPage++;

      final newStories = await _repository.getStories(
        hskLevel: _currentHskLevel,
        search: _currentSearch,
        perPage: _perPage,
        page: _currentPage,
      );

      // Merge với stories hiện tại
      final allStories = [...currentState.stories, ...newStories];

      emit(StoryLoaded(
        stories: allStories,
        currentPage: _currentPage,
        totalStories: _repository.totalStories,
        hasMore: _repository.hasMore,
        currentHskLevel: _currentHskLevel,
        currentSearch: _currentSearch,
      ));
    } catch (e) {
      // Rollback page number và emit error
      _currentPage--;
      emit(StoryError('Failed to load more stories: ${e.toString()}'));
      
      // Restore previous state
      emit(currentState);
    }
  }

  /// Filter theo HSK level
  Future<void> filterByHskLevel(String? hskLevel) async {
    await loadStories(
      hskLevel: hskLevel,
      search: _currentSearch,
    );
  }

  /// Search stories
  Future<void> searchStories(String? query) async {
    await loadStories(
      hskLevel: _currentHskLevel,
      search: query,
    );
  }

  /// Refresh - reload trang đầu tiên
  Future<void> refresh() async {
    await loadStories(
      hskLevel: _currentHskLevel,
      search: _currentSearch,
    );
  }

  /// Clear filters
  Future<void> clearFilters() async {
    await loadStories(
      hskLevel: null,
      search: null,
    );
  }
}

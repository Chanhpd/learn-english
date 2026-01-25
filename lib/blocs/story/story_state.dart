import 'package:equatable/equatable.dart';

import '../../models/entities/story.dart';

/// Base state cho Story feature
abstract class StoryState extends Equatable {
  const StoryState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class StoryInitial extends StoryState {}

/// Loading state - đang tải dữ liệu
class StoryLoading extends StoryState {}

/// Loading more state - đang load trang tiếp theo
class StoryLoadingMore extends StoryState {
  final List<Story> currentStories;
  final int currentPage;

  const StoryLoadingMore({
    required this.currentStories,
    required this.currentPage,
  });

  @override
  List<Object?> get props => [currentStories, currentPage];
}

/// Loaded state - đã tải xong danh sách stories
class StoryLoaded extends StoryState {
  final List<Story> stories;
  final int currentPage;
  final int totalStories;
  final bool hasMore;
  final String? currentHskLevel;
  final String? currentSearch;

  const StoryLoaded({
    required this.stories,
    required this.currentPage,
    required this.totalStories,
    required this.hasMore,
    this.currentHskLevel,
    this.currentSearch,
  });

  @override
  List<Object?> get props => [
        stories,
        currentPage,
        totalStories,
        hasMore,
        currentHskLevel,
        currentSearch,
      ];

  StoryLoaded copyWith({
    List<Story>? stories,
    int? currentPage,
    int? totalStories,
    bool? hasMore,
    String? currentHskLevel,
    String? currentSearch,
  }) {
    return StoryLoaded(
      stories: stories ?? this.stories,
      currentPage: currentPage ?? this.currentPage,
      totalStories: totalStories ?? this.totalStories,
      hasMore: hasMore ?? this.hasMore,
      currentHskLevel: currentHskLevel ?? this.currentHskLevel,
      currentSearch: currentSearch ?? this.currentSearch,
    );
  }
}

/// Error state
class StoryError extends StoryState {
  final String message;

  const StoryError(this.message);

  @override
  List<Object?> get props => [message];
}

/// Detail Loading state
class StoryDetailLoading extends StoryState {}

/// Detail Loaded state
class StoryDetailLoaded extends StoryState {
  final Story story;

  const StoryDetailLoaded(this.story);

  @override
  List<Object?> get props => [story];
}

/// Detail Error state
class StoryDetailError extends StoryState {
  final String message;

  const StoryDetailError(this.message);

  @override
  List<Object?> get props => [message];
}

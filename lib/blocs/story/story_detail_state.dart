import 'package:equatable/equatable.dart';

import '../../models/entities/story.dart';

/// Base state cho Story Detail
abstract class StoryDetailState extends Equatable {
  const StoryDetailState();

  @override
  List<Object?> get props => [];
}

/// Initial state
class StoryDetailInitial extends StoryDetailState {}

/// Loading state
class StoryDetailLoading extends StoryDetailState {}

/// Loaded state - đã load xong story detail
class StoryDetailLoaded extends StoryDetailState {
  final Story story;
  final bool isPlayingAudio;

  const StoryDetailLoaded({
    required this.story,
    required this.isPlayingAudio,
  });

  @override
  List<Object?> get props => [story, isPlayingAudio];

  StoryDetailLoaded copyWith({
    Story? story,
    bool? isPlayingAudio,
  }) {
    return StoryDetailLoaded(
      story: story ?? this.story,
      isPlayingAudio: isPlayingAudio ?? this.isPlayingAudio,
    );
  }
}

/// Error state
class StoryDetailError extends StoryDetailState {
  final String message;

  const StoryDetailError(this.message);

  @override
  List<Object?> get props => [message];
}

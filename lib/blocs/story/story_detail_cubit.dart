import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/story_repository.dart';
import 'story_detail_state.dart';

/// Cubit quản lý chi tiết Story
/// Bao gồm: load story detail, play audio
class StoryDetailCubit extends Cubit<StoryDetailState> {
  final StoryRepository _repository;
  final AudioPlayer _audioPlayer;
  bool _isPlaying = false;

  StoryDetailCubit({
    required StoryRepository repository,
    AudioPlayer? audioPlayer,
  })  : _repository = repository,
        _audioPlayer = audioPlayer ?? AudioPlayer(),
        super(StoryDetailInitial()) {
    _setupAudioPlayer();
  }

  /// Setup audio player listeners
  void _setupAudioPlayer() {
    _audioPlayer.onPlayerComplete.listen((_) {
      _isPlaying = false;
      final currentState = state;
      if (currentState is StoryDetailLoaded) {
        emit(currentState.copyWith(isPlayingAudio: false));
      }
    });
  }

  /// Load story detail by slug
  Future<void> loadStoryDetail(String slug) async {
    try {
      emit(StoryDetailLoading());

      final story = await _repository.getStoryBySlug(slug);

      emit(StoryDetailLoaded(
        story: story,
        isPlayingAudio: false,
      ));
    } catch (e) {
      emit(StoryDetailError('Failed to load story: ${e.toString()}'));
    }
  }

  /// Play/pause audio
  Future<void> toggleAudio() async {
    final currentState = state;
    if (currentState is! StoryDetailLoaded) return;

    try {
      if (_isPlaying) {
        await _audioPlayer.pause();
        _isPlaying = false;
        emit(currentState.copyWith(isPlayingAudio: false));
      } else {
        final audioUrl = currentState.story.audioUrl;
        if (audioUrl != null && audioUrl.isNotEmpty) {
          await _audioPlayer.play(UrlSource(audioUrl));
          _isPlaying = true;
          emit(currentState.copyWith(isPlayingAudio: true));
        }
      }
    } catch (e) {
      emit(StoryDetailError('Failed to play audio: ${e.toString()}'));
      // Restore previous state
      emit(currentState);
    }
  }

  /// Stop audio
  Future<void> stopAudio() async {
    await _audioPlayer.stop();
    _isPlaying = false;
    final currentState = state;
    if (currentState is StoryDetailLoaded) {
      emit(currentState.copyWith(isPlayingAudio: false));
    }
  }

  @override
  Future<void> close() async {
    await _audioPlayer.dispose();
    return super.close();
  }
}

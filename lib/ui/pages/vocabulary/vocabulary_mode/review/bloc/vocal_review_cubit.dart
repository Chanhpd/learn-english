import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../models/entities/vocabulary.dart';
import '../../../../../../utils/logger.dart';

part 'vocal_review_state.dart';


class VocalReviewCubit extends Cubit<VocalReviewState> {
  VocalReviewCubit({List<Vocabulary>? vocabularies}) 
      : _vocabularies = vocabularies,
        super(const VocalReviewInitial()) {
    logger.i('[VocalReviewCubit] Constructor - vocabularies count: ${vocabularies?.length ?? 0}');
  }

  final List<Vocabulary>? _vocabularies;

  /// Load vocabularies and initialize
  /// Note: Vocabularies should be provided via constructor from API
  void loadVocabularies(String lessonTitle, int lessonId) {
    emit(const VocalReviewLoading());

    logger.i('[VocalReviewCubit] loadVocabularies - lessonTitle: $lessonTitle, lessonId: $lessonId');

    // Validate vocabularies
    if (_vocabularies == null || _vocabularies.isEmpty) {
      logger.e('[VocalReviewCubit] No vocabularies provided! This should not happen in production.');
      emit(const VocalReviewError('No vocabularies available'));
      return;
    }

    logger.i('[VocalReviewCubit] Using vocabularies: ${_vocabularies.length} items');
    logger.d('[VocalReviewCubit] First vocab: ${_vocabularies.first.word}');

    // Simulate loading delay for smooth UX
    Future.delayed(const Duration(milliseconds: 300), () {
      emit(
        VocalReviewDisplaying(
          vocabularies: _vocabularies,
          currentIndex: 0,
        ),
      );
    });
  }

  /// Move to next vocabulary
  void nextVocabulary() {
    if (state is! VocalReviewDisplaying) return;

    final currentState = state as VocalReviewDisplaying;
    final nextIndex = currentState.currentIndex + 1;

    if (nextIndex < currentState.vocabularies.length) {
      emit(
        currentState.copyWith(currentIndex: nextIndex),
      );
    } else {
      // Completed all vocabularies
      emit(
        VocalReviewCompleted(
          vocabularies: currentState.vocabularies,
        ),
      );
    }
  }

  /// Move to previous vocabulary
  void previousVocabulary() {
    if (state is! VocalReviewDisplaying) return;

    final currentState = state as VocalReviewDisplaying;
    final previousIndex = currentState.currentIndex - 1;

    if (previousIndex >= 0) {
      emit(
        currentState.copyWith(currentIndex: previousIndex),
      );
    }
  }

  /// Go to specific page
  void goToPage(int index) {
    if (state is! VocalReviewDisplaying) return;

    final currentState = state as VocalReviewDisplaying;
    
    if (index >= 0 && index < currentState.vocabularies.length) {
      emit(
        currentState.copyWith(currentIndex: index),
      );
    }
  }
}

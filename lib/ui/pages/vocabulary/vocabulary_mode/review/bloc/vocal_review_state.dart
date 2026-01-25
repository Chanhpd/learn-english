part of 'vocal_review_cubit.dart';

abstract class VocalReviewState {
  const VocalReviewState();
}

class VocalReviewInitial extends VocalReviewState {
  const VocalReviewInitial();
}

class VocalReviewLoading extends VocalReviewState {
  const VocalReviewLoading();
}

class VocalReviewDisplaying extends VocalReviewState {
  final List<Vocabulary> vocabularies;
  final int currentIndex;

  const VocalReviewDisplaying({
    required this.vocabularies,
    required this.currentIndex,
  });

  VocalReviewDisplaying copyWith({
    List<Vocabulary>? vocabularies,
    int? currentIndex,
  }) {
    return VocalReviewDisplaying(
      vocabularies: vocabularies ?? this.vocabularies,
      currentIndex: currentIndex ?? this.currentIndex,
    );
  }
}

class VocalReviewCompleted extends VocalReviewState {
  final List<Vocabulary> vocabularies;

  const VocalReviewCompleted({
    required this.vocabularies,
  });
}

class VocalReviewError extends VocalReviewState {
  final String message;

  const VocalReviewError(this.message);
}

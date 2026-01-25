/// Configuration for vocabulary quiz
class VocabularyQuizConfig {
  final QuizDuration duration;
  final int hskLevel;
  final List<QuestionType> questionTypes;

  const VocabularyQuizConfig({
    required this.duration,
    required this.hskLevel,
    required this.questionTypes,
  });

  int get questionCount {
    switch (duration) {
      case QuizDuration.quick:
        return 7;
      case QuizDuration.medium:
        return 15;
      case QuizDuration.full:
        return 25;
    }
  }

  int get timeInMinutes {
    switch (duration) {
      case QuizDuration.quick:
        return 3;
      case QuizDuration.medium:
        return 7;
      case QuizDuration.full:
        return 15;
    }
  }

  int get timeInSeconds => timeInMinutes * 60;
}

/// Quiz duration types
enum QuizDuration {
  quick,   // 2-3 phút, 5-7 câu
  medium,  // 5-7 phút, 10-15 câu
  full,    // 10-15 phút, 20-25 câu
}

/// Question types for vocabulary quiz
enum QuestionType {
  multipleChoice,      // Chữ Hán → nghĩa
  reverseMultipleChoice, // Nghĩa → chữ Hán
  pinyinQuiz,          // Chữ Hán → pinyin
  listenAndChoose,     // Audio → chọn đáp án
  matchPairs,          // Ghép đôi
}

extension QuizDurationExtension on QuizDuration {
  String get name {
    switch (this) {
      case QuizDuration.quick:
        return 'Quick Review';
      case QuizDuration.medium:
        return 'Standard Practice';
      case QuizDuration.full:
        return 'Full Test';
    }
  }

  String get description {
    switch (this) {
      case QuizDuration.quick:
        return 'Daily practice';
      case QuizDuration.medium:
        return 'Topic-based learning';
      case QuizDuration.full:
        return 'Comprehensive test';
    }
  }

  String get emoji {
    switch (this) {
      case QuizDuration.quick:
        return '🧩';
      case QuizDuration.medium:
        return '📘';
      case QuizDuration.full:
        return '🏆';
    }
  }
}

extension QuestionTypeExtension on QuestionType {
  String get name {
    switch (this) {
      case QuestionType.multipleChoice:
        return 'Character → Meaning';
      case QuestionType.reverseMultipleChoice:
        return 'Meaning → Character';
      case QuestionType.pinyinQuiz:
        return 'Character → Pinyin';
      case QuestionType.listenAndChoose:
        return 'Listen & Choose';
      case QuestionType.matchPairs:
        return 'Match Pairs';
    }
  }
}

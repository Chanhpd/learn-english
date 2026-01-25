import 'dart:convert';

/// Main exam collection model for a specific HSK level
class HskLevelExams {
  final int? hskLevel;
  final String? level; // For HSK2 format
  final int totalExams;
  final int totalQuestions;
  final List<HskExam> exams;

  HskLevelExams({
    this.hskLevel,
    this.level,
    required this.totalExams,
    required this.totalQuestions,
    required this.exams,
  });

  factory HskLevelExams.fromJson(Map<String, dynamic> json) {
    return HskLevelExams(
      hskLevel: json['hsk_level'] as int?,
      level: json['level'] as String?,
      totalExams: json['total_exams'] as int,
      totalQuestions: json['total_questions'] as int,
      exams: (json['exams'] as List<dynamic>)
          .map((e) => HskExam.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (hskLevel != null) 'hsk_level': hskLevel,
      if (level != null) 'level': level,
      'total_exams': totalExams,
      'total_questions': totalQuestions,
      'exams': exams.map((e) => e.toJson()).toList(),
    };
  }

  /// Get the level number (works for both formats)
  int getLevelNumber() => hskLevel ?? int.parse(level?.split(' ').last ?? '0');
}

/// Individual HSK exam
class HskExam {
  final String examId;
  final String examTitle;
  final int examLevel;
  final int totalQuestions;
  final int totalTimeMinutes;
  final List<ExamSection> sections;

  HskExam({
    required this.examId,
    required this.examTitle,
    required this.examLevel,
    required this.totalQuestions,
    required this.totalTimeMinutes,
    required this.sections,
  });

  factory HskExam.fromJson(Map<String, dynamic> json) {
    return HskExam(
      examId: json['exam_id'] as String,
      examTitle: json['exam_title'] as String,
      examLevel: json['exam_level'] as int,
      totalQuestions: json['total_questions'] as int,
      totalTimeMinutes: json['total_time_minutes'] as int,
      sections: (json['sections'] as List<dynamic>)
          .map((e) => ExamSection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exam_id': examId,
      'exam_title': examTitle,
      'exam_level': examLevel,
      'total_questions': totalQuestions,
      'total_time_minutes': totalTimeMinutes,
      'sections': sections.map((e) => e.toJson()).toList(),
    };
  }

  /// Get section by type (listening, reading, writing)
  ExamSection? getSectionByType(SectionType type) {
    try {
      return sections.firstWhere(
        (s) => s.sectionType == type,
      );
    } catch (e) {
      return null;
    }
  }

  /// Get listening section
  ExamSection? get listeningSection => getSectionByType(SectionType.listening);

  /// Get reading section
  ExamSection? get readingSection => getSectionByType(SectionType.reading);

  /// Get writing section
  ExamSection? get writingSection => getSectionByType(SectionType.writing);
}

/// Section types enum
enum SectionType {
  listening,
  reading,
  writing;

  static SectionType fromString(String value) {
    switch (value.toLowerCase()) {
      case 'listening':
        return SectionType.listening;
      case 'reading':
        return SectionType.reading;
      case 'writing':
        return SectionType.writing;
      default:
        throw ArgumentError('Unknown section type: $value');
    }
  }

  String toJson() => toString().split('.').last;

  String get displayName {
    switch (this) {
      case SectionType.listening:
        return '听力 (Listening)';
      case SectionType.reading:
        return '阅读 (Reading)';
      case SectionType.writing:
        return '写作 (Writing)';
    }
  }

  String get icon {
    switch (this) {
      case SectionType.listening:
        return '🎧';
      case SectionType.reading:
        return '📖';
      case SectionType.writing:
        return '✍️';
    }
  }
}

/// Exam section (listening, reading, writing)
class ExamSection {
  final SectionType sectionType;
  final String sectionTitle;
  final String examUrl;
  final String? audioFile;
  final int timeLimitMinutes;
  final String questionRange;
  final int totalParts;
  final int totalQuestions;
  final List<ExamPart> parts;

  ExamSection({
    required this.sectionType,
    required this.sectionTitle,
    required this.examUrl,
    this.audioFile,
    required this.timeLimitMinutes,
    required this.questionRange,
    required this.totalParts,
    required this.totalQuestions,
    required this.parts,
  });

  factory ExamSection.fromJson(Map<String, dynamic> json) {
    return ExamSection(
      sectionType: SectionType.fromString(json['section_type'] as String),
      sectionTitle: json['section_title'] as String,
      examUrl: json['exam_url'] as String,
      audioFile: json['audio_file'] as String?,
      timeLimitMinutes: json['time_limit_minutes'] as int,
      questionRange: json['question_range'] as String,
      totalParts: json['total_parts'] as int,
      totalQuestions: json['total_questions'] as int,
      parts: (json['parts'] as List<dynamic>)
          .map((e) => ExamPart.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'section_type': sectionType.toJson(),
      'section_title': sectionTitle,
      'exam_url': examUrl,
      'audio_file': audioFile,
      'time_limit_minutes': timeLimitMinutes,
      'question_range': questionRange,
      'total_parts': totalParts,
      'total_questions': totalQuestions,
      'parts': parts.map((e) => e.toJson()).toList(),
    };
  }

  /// Get all questions from all parts
  List<ExamQuestion> getAllQuestions() {
    return parts.expand((part) => part.questions).toList();
  }
}

/// Question types enum
enum ExamQuestionType {
  trueFalse,
  multipleChoice,
  multipleChoiceImages,
  multipleChoiceText,
  matching,
  matchingSentence,
  matchingQuestionAnswer,
  sentencePictureMatch,
  sentenceCompletion,
  fillInBlank,
  comprehension,
  writing;

  static ExamQuestionType fromString(String value) {
    switch (value) {
      case 'TRUE_FALSE':
        return ExamQuestionType.trueFalse;
      case 'MULTIPLE_CHOICE':
        return ExamQuestionType.multipleChoice;
      case 'MULTIPLE_CHOICE_IMAGES':
        return ExamQuestionType.multipleChoiceImages;
      case 'MULTIPLE_CHOICE_TEXT':
        return ExamQuestionType.multipleChoiceText;
      case 'MATCHING':
        return ExamQuestionType.matching;
      case 'MATCHING_SENTENCE':
        return ExamQuestionType.matchingSentence;
      case 'MATCHING_QUESTION_ANSWER':
        return ExamQuestionType.matchingQuestionAnswer;
      case 'SENTENCE_PICTURE_MATCH':
        return ExamQuestionType.sentencePictureMatch;
      case 'SENTENCE_COMPLETION':
        return ExamQuestionType.sentenceCompletion;
      case 'FILL_IN_BLANK':
        return ExamQuestionType.fillInBlank;
      case 'COMPREHENSION':
        return ExamQuestionType.comprehension;
      case 'WRITING':
        return ExamQuestionType.writing;
      default:
        throw ArgumentError('Unknown question type: $value');
    }
  }

  String toJson() {
    switch (this) {
      case ExamQuestionType.trueFalse:
        return 'TRUE_FALSE';
      case ExamQuestionType.multipleChoice:
        return 'MULTIPLE_CHOICE';
      case ExamQuestionType.multipleChoiceImages:
        return 'MULTIPLE_CHOICE_IMAGES';
      case ExamQuestionType.multipleChoiceText:
        return 'MULTIPLE_CHOICE_TEXT';
      case ExamQuestionType.matching:
        return 'MATCHING';
      case ExamQuestionType.matchingSentence:
        return 'MATCHING_SENTENCE';
      case ExamQuestionType.matchingQuestionAnswer:
        return 'MATCHING_QUESTION_ANSWER';
      case ExamQuestionType.sentencePictureMatch:
        return 'SENTENCE_PICTURE_MATCH';
      case ExamQuestionType.sentenceCompletion:
        return 'SENTENCE_COMPLETION';
      case ExamQuestionType.fillInBlank:
        return 'FILL_IN_BLANK';
      case ExamQuestionType.comprehension:
        return 'COMPREHENSION';
      case ExamQuestionType.writing:
        return 'WRITING';
    }
  }

  String get displayName {
    switch (this) {
      case ExamQuestionType.trueFalse:
        return 'Đúng/Sai';
      case ExamQuestionType.multipleChoice:
        return 'Chọn đáp án đúng';
      case ExamQuestionType.multipleChoiceImages:
        return 'Chọn hình ảnh đúng';
      case ExamQuestionType.multipleChoiceText:
        return 'Chọn văn bản đúng';
      case ExamQuestionType.matching:
        return 'Ghép cặp';
      case ExamQuestionType.matchingSentence:
        return 'Ghép câu với hình';
      case ExamQuestionType.matchingQuestionAnswer:
        return 'Ghép câu hỏi - câu trả lời';
      case ExamQuestionType.sentencePictureMatch:
        return 'Nối câu với hình';
      case ExamQuestionType.sentenceCompletion:
        return 'Hoàn thành câu';
      case ExamQuestionType.fillInBlank:
        return 'Điền vào chỗ trống';
      case ExamQuestionType.comprehension:
        return 'Đọc hiểu';
      case ExamQuestionType.writing:
        return 'Viết';
    }
  }
}

/// Part of an exam section
class ExamPart {
  final int partNumber;
  final String partTitle;
  final String description;
  final ExamQuestionType questionType;
  final String? instructions;
  final List<ExamQuestion> questions;
  final List<QuestionOption>? sharedOptions;

  ExamPart({
    required this.partNumber,
    required this.partTitle,
    required this.description,
    required this.questionType,
    this.instructions,
    required this.questions,
    this.sharedOptions,
  });

  factory ExamPart.fromJson(Map<String, dynamic> json) {
    return ExamPart(
      partNumber: json['part_number'] as int,
      partTitle: json['part_title'] as String,
      description: json['description'] as String,
      questionType: ExamQuestionType.fromString(json['question_type'] as String),
      instructions: json['instructions'] as String?,
      questions: (json['questions'] as List<dynamic>)
          .map((e) => ExamQuestion.fromJson(e as Map<String, dynamic>))
          .toList(),
      sharedOptions: json['shared_options'] != null
          ? (json['shared_options'] as List<dynamic>)
              .map((e) => QuestionOption.fromJson(e as Map<String, dynamic>))
              .toList()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'part_number': partNumber,
      'part_title': partTitle,
      'description': description,
      'question_type': questionType.toJson(),
      if (instructions != null) 'instructions': instructions,
      'questions': questions.map((e) => e.toJson()).toList(),
      if (sharedOptions != null)
        'shared_options': sharedOptions!.map((e) => e.toJson()).toList(),
    };
  }
}

/// Individual question
class ExamQuestion {
  final int questionNumber;
  final String questionText;
  final String? questionTextPinyin;
  final String? passage;
  final String? passagePinyin;
  final String? question;
  final String? image;
  final String? imageUrl;
  final String? sentence;
  final List<QuestionOption> options;
  final String? correctAnswer;

  ExamQuestion({
    required this.questionNumber,
    required this.questionText,
    this.questionTextPinyin,
    this.passage,
    this.passagePinyin,
    this.question,
    this.image,
    this.imageUrl,
    this.sentence,
    required this.options,
    this.correctAnswer,
  });

  factory ExamQuestion.fromJson(Map<String, dynamic> json) {
    return ExamQuestion(
      questionNumber: json['question_number'] as int,
      questionText: json['question_text'] as String,
      questionTextPinyin: json['question_text_pinyin'] as String?,
      passage: json['passage'] as String?,
      passagePinyin: json['passage_pinyin'] as String?,
      question: json['question'] as String?,
      image: json['image'] as String?,
      imageUrl: json['image_url'] as String?,
      sentence: json['sentence'] as String?,
      options: (json['options'] as List<dynamic>)
          .map((e) => QuestionOption.fromJson(e as Map<String, dynamic>))
          .toList(),
      correctAnswer: json['correct_answer'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'question_number': questionNumber,
      'question_text': questionText,
      if (questionTextPinyin != null) 'question_text_pinyin': questionTextPinyin,
      if (passage != null) 'passage': passage,
      if (passagePinyin != null) 'passage_pinyin': passagePinyin,
      if (question != null) 'question': question,
      if (image != null) 'image': image,
      if (imageUrl != null) 'image_url': imageUrl,
      if (sentence != null) 'sentence': sentence,
      'options': options.map((e) => e.toJson()).toList(),
      if (correctAnswer != null) 'correct_answer': correctAnswer,
    };
  }

  /// Get the image URL (check both image and imageUrl fields)
  String? get displayImage => image ?? imageUrl;

  /// Check if user's answer is correct
  bool isCorrect(String userAnswer) {
    return userAnswer.toUpperCase() == correctAnswer?.toUpperCase();
  }

  /// Get the correct option
  QuestionOption? get correctOption {
    if (correctAnswer == null) return null;
    try {
      return options.firstWhere(
        (opt) => opt.option.toUpperCase() == correctAnswer!.toUpperCase(),
      );
    } catch (e) {
      return null;
    }
  }
}

/// Question option/choice
class QuestionOption {
  final String option;
  final String text;
  final String? image;

  QuestionOption({
    required this.option,
    required this.text,
    this.image,
  });

  factory QuestionOption.fromJson(Map<String, dynamic> json) {
    return QuestionOption(
      option: json['option'] as String,
      text: json['text'] as String,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'option': option,
      'text': text,
      if (image != null) 'image': image,
    };
  }

  /// Check if this option has an image
  bool get hasImage => image != null && image!.isNotEmpty;
}

/// Helper class to load exams from JSON
class HskExamLoader {
  /// Load exam collection from JSON string
  static HskLevelExams loadFromJson(String jsonString) {
    final Map<String, dynamic> json = jsonDecode(jsonString);
    return HskLevelExams.fromJson(json);
  }

  /// Load single exam from JSON string
  static HskExam loadSingleExam(String jsonString) {
    final Map<String, dynamic> json = jsonDecode(jsonString);
    return HskExam.fromJson(json);
  }

  /// Convert exam collection back to JSON string
  static String toJsonString(HskLevelExams exams, {bool pretty = false}) {
    final json = exams.toJson();
    if (pretty) {
      return const JsonEncoder.withIndent('  ').convert(json);
    }
    return jsonEncode(json);
  }

  /// Convert single exam back to JSON string
  static String singleExamToJsonString(HskExam exam, {bool pretty = false}) {
    final json = exam.toJson();
    if (pretty) {
      return const JsonEncoder.withIndent('  ').convert(json);
    }
    return jsonEncode(json);
  }
}

/// Extension methods for easier data access
extension HskExamExtensions on HskExam {
  /// Get total number of listening questions
  int get listeningQuestionCount => listeningSection?.totalQuestions ?? 0;

  /// Get total number of reading questions
  int get readingQuestionCount => readingSection?.totalQuestions ?? 0;

  /// Get total number of writing questions
  int get writingQuestionCount => writingSection?.totalQuestions ?? 0;

  /// Get all questions from all sections
  List<ExamQuestion> get allQuestions {
    return sections.expand((section) => section.getAllQuestions()).toList();
  }

  /// Get questions by section type
  List<ExamQuestion> getQuestionsBySection(SectionType type) {
    return getSectionByType(type)?.getAllQuestions() ?? [];
  }
}

extension QuestionListExtensions on List<ExamQuestion> {
  /// Calculate score based on user answers
  int calculateScore(Map<int, String> userAnswers) {
    int correct = 0;
    for (var question in this) {
      final userAnswer = userAnswers[question.questionNumber];
      if (userAnswer != null && question.isCorrect(userAnswer)) {
        correct++;
      }
    }
    return correct;
  }

  /// Get percentage score
  double calculatePercentage(Map<int, String> userAnswers) {
    if (isEmpty) return 0.0;
    return (calculateScore(userAnswers) / length) * 100;
  }
}

/// Model for storing user's exam result
class ExamResult {
  final String examId;
  final SectionType sectionType;
  final Map<int, String> userAnswers;
  final int totalQuestions;
  final int correctAnswers;
  final int timeSpentSeconds;
  final DateTime completedAt;

  ExamResult({
    required this.examId,
    required this.sectionType,
    required this.userAnswers,
    required this.totalQuestions,
    required this.correctAnswers,
    required this.timeSpentSeconds,
    required this.completedAt,
  });

  double get percentage => totalQuestions > 0 
      ? (correctAnswers / totalQuestions) * 100 
      : 0.0;

  bool get isPassed => percentage >= 60;

  String get grade {
    if (percentage >= 90) return 'A';
    if (percentage >= 80) return 'B';
    if (percentage >= 70) return 'C';
    if (percentage >= 60) return 'D';
    return 'F';
  }
}

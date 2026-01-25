import 'package:equatable/equatable.dart';

/// Model cho câu ngữ cảnh (dùng cho Quiz và các bài tập)
/// Mỗi từ vựng có thể có nhiều câu ngữ cảnh khác nhau
class ContextSentence extends Equatable {
  final String id;
  final String vocabularyId;      // ID của từ vựng
  final String sentence;           // Câu với ___ là chỗ trống (tiếng Trung hoặc ngôn ngữ đang học)
  final String sentenceVi;         // Dịch tiếng Việt
  final String? sentenceEn;        // Dịch tiếng Anh (optional)
  final String? pinyinSentence;    // Phiên âm Pinyin của câu (cho tiếng Trung)
  final int blankPosition;         // Vị trí của từ trong câu (0-based)
  final String difficulty;         // 'easy', 'medium', 'hard'
  final List<String>? hints;       // Gợi ý nếu cần
  
  final DateTime createdAt;
  final DateTime updatedAt;

  const ContextSentence({
    required this.id,
    required this.vocabularyId,
    required this.sentence,
    required this.sentenceVi,
    this.sentenceEn,
    this.pinyinSentence,
    this.blankPosition = 0,
    this.difficulty = 'medium',
    this.hints,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ContextSentence.fromJson(Map<String, dynamic> json) {
    return ContextSentence(
      id: json['id']?.toString() ?? '',
      vocabularyId: json['vocabulary_id']?.toString() ?? '',
      sentence: json['sentence'] as String,
      sentenceVi: json['sentence_vi'] as String? ?? '',
      sentenceEn: json['sentence_en'] as String?,
      pinyinSentence: json['pinyin_sentence'] as String?,
      blankPosition: json['blank_position'] as int? ?? 0,
      difficulty: json['difficulty'] as String? ?? 'medium',
      hints: (json['hints'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vocabulary_id': vocabularyId,
      'sentence': sentence,
      'sentence_vi': sentenceVi,
      'sentence_en': sentenceEn,
      'pinyin_sentence': pinyinSentence,
      'blank_position': blankPosition,
      'difficulty': difficulty,
      'hints': hints,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ContextSentence copyWith({
    String? id,
    String? vocabularyId,
    String? sentence,
    String? sentenceVi,
    String? sentenceEn,
    String? pinyinSentence,
    int? blankPosition,
    String? difficulty,
    List<String>? hints,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ContextSentence(
      id: id ?? this.id,
      vocabularyId: vocabularyId ?? this.vocabularyId,
      sentence: sentence ?? this.sentence,
      sentenceVi: sentenceVi ?? this.sentenceVi,
      sentenceEn: sentenceEn ?? this.sentenceEn,
      pinyinSentence: pinyinSentence ?? this.pinyinSentence,
      blankPosition: blankPosition ?? this.blankPosition,
      difficulty: difficulty ?? this.difficulty,
      hints: hints ?? this.hints,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        vocabularyId,
        sentence,
        sentenceVi,
        sentenceEn,
        pinyinSentence,
        blankPosition,
        difficulty,
        hints,
        createdAt,
        updatedAt,
      ];
}

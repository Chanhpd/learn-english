import 'package:equatable/equatable.dart';

class Word extends Equatable {
  final int id;
  final String word;
  final String? phonetic;
  final String? partOfSpeech;
  final String meaning;           // Nghĩa tiếng Anh
  final String? meaningZh;        // Nghĩa tiếng Trung
  final String? meaningEs;        // Nghĩa tiếng Tây Ban Nha
  final String? meaningVi;        // Nghĩa tiếng Việt
  final String? meaningRu;        // Nghĩa tiếng Nga
  final String? meaningJa;        // Nghĩa tiếng Nhật
  final String? exampleSentence;
  final String? synonyms;
  final String? antonyms;
  final String? topic;
  final String? level;
  final bool isFavorite;
  final int reviewCount;
  final DateTime? lastReviewed;

  const Word({
    required this.id,
    required this.word,
    this.phonetic,
    this.partOfSpeech,
    required this.meaning,
    this.meaningZh,
    this.meaningEs,
    this.meaningVi,
    this.meaningRu,
    this.meaningJa,
    this.exampleSentence,
    this.synonyms,
    this.antonyms,
    this.topic,
    this.level,
    this.isFavorite = false,
    this.reviewCount = 0,
    this.lastReviewed,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      id: json['id'] as int,
      word: json['word'] as String,
      phonetic: json['phonetic'] as String?,
      partOfSpeech: json['part_of_speech'] as String?,
      meaning: json['meaning'] as String,
      meaningZh: json['meaning_zh'] as String?,
      meaningEs: json['meaning_es'] as String?,
      meaningVi: json['meaning_vi'] as String?,
      meaningRu: json['meaning_ru'] as String?,
      meaningJa: json['meaning_ja'] as String?,
      exampleSentence: json['example_sentence'] as String?,
      synonyms: json['synonyms'] as String?,
      antonyms: json['antonyms'] as String?,
      topic: json['topic'] as String?,
      level: json['level'] as String?,
      isFavorite: (json['is_favorite'] as int? ?? 0) == 1,
      reviewCount: json['review_count'] as int? ?? 0,
      lastReviewed: json['last_reviewed'] != null 
          ? DateTime.parse(json['last_reviewed'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'word': word,
      'phonetic': phonetic,
      'part_of_speech': partOfSpeech,
      'meaning': meaning,
      'meaning_zh': meaningZh,
      'meaning_es': meaningEs,
      'meaning_vi': meaningVi,
      'meaning_ru': meaningRu,
      'meaning_ja': meaningJa,
      'example_sentence': exampleSentence,
      'synonyms': synonyms,
      'antonyms': antonyms,
      'topic': topic,
      'level': level,
      'is_favorite': isFavorite ? 1 : 0,
      'review_count': reviewCount,
      'last_reviewed': lastReviewed?.toIso8601String(),
    };
  }

  Word copyWith({
    int? id,
    String? word,
    String? phonetic,
    String? partOfSpeech,
    String? meaning,
    String? meaningZh,
    String? meaningEs,
    String? meaningVi,
    String? meaningRu,
    String? meaningJa,
    String? exampleSentence,
    String? synonyms,
    String? antonyms,
    String? topic,
    String? level,
    bool? isFavorite,
    int? reviewCount,
    DateTime? lastReviewed,
  }) {
    return Word(
      id: id ?? this.id,
      word: word ?? this.word,
      phonetic: phonetic ?? this.phonetic,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      meaning: meaning ?? this.meaning,
      meaningZh: meaningZh ?? this.meaningZh,
      meaningEs: meaningEs ?? this.meaningEs,
      meaningVi: meaningVi ?? this.meaningVi,
      meaningRu: meaningRu ?? this.meaningRu,
      meaningJa: meaningJa ?? this.meaningJa,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      synonyms: synonyms ?? this.synonyms,
      antonyms: antonyms ?? this.antonyms,
      topic: topic ?? this.topic,
      level: level ?? this.level,
      isFavorite: isFavorite ?? this.isFavorite,
      reviewCount: reviewCount ?? this.reviewCount,
      lastReviewed: lastReviewed ?? this.lastReviewed,
    );
  }

  @override
  List<Object?> get props => [
        id,
        word,
        phonetic,
        partOfSpeech,
        meaning,
        meaningZh,
        meaningEs,
        meaningVi,
        meaningRu,
        meaningJa,
        exampleSentence,
        synonyms,
        antonyms,
        topic,
        level,
        isFavorite,
        reviewCount,
        lastReviewed,
      ];
}

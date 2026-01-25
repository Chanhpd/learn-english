import 'package:equatable/equatable.dart';
import 'topic.dart';

/// Model đại diện cho một từ vựng với đầy đủ thông tin
/// Kết hợp từ Word cũ nhưng có cấu trúc rõ ràng hơn
class Vocabulary extends Equatable {
  final String id;
  final String word;
  final String? phonetic;
  final String? partOfSpeech;
  
  // Nghĩa đa ngôn ngữ
  final String meaning; // Nghĩa chính (tiếng Anh hoặc ngôn ngữ mặc định)
  final String? meaningVi; // Nghĩa tiếng Việt
  final String? meaningZh; // Nghĩa tiếng Trung
  final String? meaningEs; // Nghĩa tiếng Tây Ban Nha
  final String? meaningRu; // Nghĩa tiếng Nga
  final String? meaningJa; // Nghĩa tiếng Nhật
  
  // Ví dụ và mở rộng
  final String? exampleSentence;
  final String? exampleTranslation;
  final String? synonyms;
  final String? antonyms;
  final String? definition; // Định nghĩa chi tiết bằng tiếng Anh
  final String? exampleHighlight; // Từ cần highlight trong câu ví dụ
  final List<String>? relatedWords; // Các từ liên quan
  
  // Thông tin đặc thù cho tiếng Trung
  final String? pinyin;              // Phiên âm Pinyin: "nǐ hǎo"
  final String? traditional;         // Chữ phồn thể: "你好" 
  final String? simplified;          // Chữ giản thể: "你好"
  final String? radicalInfo;         // Thông tin bộ thủ: "亻(người) + 尔"
  final int? strokeCount;            // Số nét
  final String? tonePattern;         // Mẫu thanh điệu: "3-3" -> "2-3"
  final List<String>? similarChars;  // Các chữ tương tự dễ nhầm
  
  // Media
  final String? pronunciationAudio;
  final String? imageUrl;
  
  // Phân loại
  final String level; // A1, A2, B1, B2, C1, C2
  final Topic? topic;
  
  // Metadata
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Vocabulary({
    required this.id,
    required this.word,
    this.phonetic,
    this.partOfSpeech,
    required this.meaning,
    this.meaningVi,
    this.meaningZh,
    this.meaningEs,
    this.meaningRu,
    this.meaningJa,
    this.exampleSentence,
    this.exampleTranslation,
    this.synonyms,
    this.antonyms,
    this.definition,
    this.exampleHighlight,
    this.relatedWords,
    this.pinyin,
    this.traditional,
    this.simplified,
    this.radicalInfo,
    this.strokeCount,
    this.tonePattern,
    this.similarChars,
    this.pronunciationAudio,
    this.imageUrl,
    required this.level,
    this.topic,
    this.createdAt,
    this.updatedAt,
  });

  /// Getter for backward compatibility - returns exampleSentence
  String? get example => exampleSentence;

  /// Factory để convert từ VocabularyData (API response)
  factory Vocabulary.fromApiData(dynamic apiData) {
    return Vocabulary(
      id: apiData.id.toString(),
      word: apiData.word,
      phonetic: apiData.phonetic,
      partOfSpeech: apiData.partOfSpeech,
      meaning: apiData.meaning,
      meaningVi: apiData.meaningVi,
      meaningZh: apiData.meaningZh,
      exampleSentence: apiData.exampleSentence,
      exampleTranslation: apiData.exampleTranslation,
      definition: apiData.definition,
      exampleHighlight: apiData.exampleHighlight,
      relatedWords: apiData.relatedWords,
      pinyin: apiData.pinyin,
      traditional: apiData.traditional,
      simplified: apiData.simplified,
      radicalInfo: apiData.radicalInfo,
      strokeCount: apiData.strokeCount,
      tonePattern: apiData.tonePattern,
      similarChars: apiData.similarChars,
      pronunciationAudio: apiData.pronunciationAudio,
      imageUrl: apiData.imageUrl,
      level: apiData.level,
      createdAt: DateTime.tryParse(apiData.createdAt),
      updatedAt: DateTime.tryParse(apiData.updatedAt),
    );
  }

  factory Vocabulary.fromJson(Map<String, dynamic> json) {
    return Vocabulary(
      id: json['id']?.toString() ?? '',
      word: json['word'] as String,
      phonetic: json['phonetic'] as String?,
      partOfSpeech: json['part_of_speech'] as String?,
      meaning: json['meaning'] as String,
      meaningVi: json['meaning_vi'] as String?,
      meaningZh: json['meaning_zh'] as String?,
      meaningEs: json['meaning_es'] as String?,
      meaningRu: json['meaning_ru'] as String?,
      meaningJa: json['meaning_ja'] as String?,
      exampleSentence: json['example_sentence'] as String?,
      exampleTranslation: json['example_translation'] as String?,
      synonyms: json['synonyms'] as String?,
      antonyms: json['antonyms'] as String?,
      definition: json['definition'] as String?,
      exampleHighlight: json['example_highlight'] as String?,
      relatedWords: json['related_words'] != null
          ? List<String>.from(json['related_words'] as List)
          : null,
      pinyin: json['pinyin'] as String?,
      traditional: json['traditional'] as String?,
      simplified: json['simplified'] as String?,
      radicalInfo: json['radical_info'] as String?,
      strokeCount: json['stroke_count'] != null 
          ? (json['stroke_count'] is int 
              ? json['stroke_count'] as int 
              : int.tryParse(json['stroke_count'].toString()))
          : null,
      tonePattern: json['tone_pattern'] as String?,
      similarChars: json['similar_chars'] != null
          ? List<String>.from(json['similar_chars'] as List)
          : null,
      pronunciationAudio: json['pronunciation_audio'] as String?,
      imageUrl: json['image_url'] as String?,
      level: json['level'] as String? ?? 'A1',
      topic: json['topic'] != null
          ? Topic.fromJson(json['topic'] as Map<String, dynamic>)
          : null,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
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
      'meaning_vi': meaningVi,
      'meaning_zh': meaningZh,
      'meaning_es': meaningEs,
      'meaning_ru': meaningRu,
      'meaning_ja': meaningJa,
      'example_sentence': exampleSentence,
      'example_translation': exampleTranslation,
      'synonyms': synonyms,
      'antonyms': antonyms,
      'definition': definition,
      'example_highlight': exampleHighlight,
      'related_words': relatedWords,
      'pinyin': pinyin,
      'traditional': traditional,
      'simplified': simplified,
      'radical_info': radicalInfo,
      'stroke_count': strokeCount,
      'tone_pattern': tonePattern,
      'similar_chars': similarChars,
      'pronunciation_audio': pronunciationAudio,
      'image_url': imageUrl,
      'level': level,
      'topic': topic?.toJson(),
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Vocabulary copyWith({
    String? id,
    String? word,
    String? phonetic,
    String? partOfSpeech,
    String? meaning,
    String? meaningVi,
    String? meaningZh,
    String? meaningEs,
    String? meaningRu,
    String? meaningJa,
    String? exampleSentence,
    String? exampleTranslation,
    String? synonyms,
    String? antonyms,
    String? definition,
    String? exampleHighlight,
    List<String>? relatedWords,
    String? pinyin,
    String? traditional,
    String? simplified,
    String? radicalInfo,
    int? strokeCount,
    String? tonePattern,
    List<String>? similarChars,
    String? pronunciationAudio,
    String? imageUrl,
    String? level,
    Topic? topic,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vocabulary(
      id: id ?? this.id,
      word: word ?? this.word,
      phonetic: phonetic ?? this.phonetic,
      partOfSpeech: partOfSpeech ?? this.partOfSpeech,
      meaning: meaning ?? this.meaning,
      meaningVi: meaningVi ?? this.meaningVi,
      meaningZh: meaningZh ?? this.meaningZh,
      meaningEs: meaningEs ?? this.meaningEs,
      meaningRu: meaningRu ?? this.meaningRu,
      meaningJa: meaningJa ?? this.meaningJa,
      exampleSentence: exampleSentence ?? this.exampleSentence,
      exampleTranslation: exampleTranslation ?? this.exampleTranslation,
      synonyms: synonyms ?? this.synonyms,
      antonyms: antonyms ?? this.antonyms,
      definition: definition ?? this.definition,
      exampleHighlight: exampleHighlight ?? this.exampleHighlight,
      relatedWords: relatedWords ?? this.relatedWords,
      pinyin: pinyin ?? this.pinyin,
      traditional: traditional ?? this.traditional,
      simplified: simplified ?? this.simplified,
      radicalInfo: radicalInfo ?? this.radicalInfo,
      strokeCount: strokeCount ?? this.strokeCount,
      tonePattern: tonePattern ?? this.tonePattern,
      similarChars: similarChars ?? this.similarChars,
      pronunciationAudio: pronunciationAudio ?? this.pronunciationAudio,
      imageUrl: imageUrl ?? this.imageUrl,
      level: level ?? this.level,
      topic: topic ?? this.topic,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        word,
        phonetic,
        partOfSpeech,
        meaning,
        meaningVi,
        meaningZh,
        meaningEs,
        meaningRu,
        meaningJa,
        exampleSentence,
        exampleTranslation,
        synonyms,
        antonyms,
        definition,
        exampleHighlight,
        relatedWords,
        pinyin,
        traditional,
        simplified,
        radicalInfo,
        strokeCount,
        tonePattern,
        similarChars,
        pronunciationAudio,
        imageUrl,
        level,
        topic,
        createdAt,
        updatedAt,
      ];
}

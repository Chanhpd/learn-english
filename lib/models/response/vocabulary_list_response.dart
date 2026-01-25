import 'package:equatable/equatable.dart';

/// Response model cho API GET /api/topics/{id}/vocabularies
/// Chứa danh sách vocabularies với pagination
class VocabularyListResponse extends Equatable {
  final bool success;
  final String language;
  final VocabularyPaginatedData data;

  const VocabularyListResponse({
    required this.success,
    required this.language,
    required this.data,
  });

  factory VocabularyListResponse.fromJson(Map<String, dynamic> json) {
    return VocabularyListResponse(
      success: json['success'] as bool? ?? false,
      language: json['language'] as String? ?? 'en',
      data: VocabularyPaginatedData.fromJson(json['data'] as Map<String, dynamic>),
    );
  }

  @override
  List<Object?> get props => [success, language, data];
}

/// Paginated data cho vocabularies
class VocabularyPaginatedData extends Equatable {
  final int currentPage;
  final List<VocabularyData> data;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;

  const VocabularyPaginatedData({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    this.nextPageUrl,
    required this.path,
    required this.perPage,
    this.prevPageUrl,
    required this.to,
    required this.total,
  });

  factory VocabularyPaginatedData.fromJson(Map<String, dynamic> json) {
    return VocabularyPaginatedData(
      currentPage: json['current_page'] as int? ?? 1,
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => VocabularyData.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      firstPageUrl: json['first_page_url'] as String? ?? '',
      from: json['from'] as int? ?? 0,
      lastPage: json['last_page'] as int? ?? 1,
      lastPageUrl: json['last_page_url'] as String? ?? '',
      nextPageUrl: json['next_page_url'] as String?,
      path: json['path'] as String? ?? '',
      perPage: json['per_page'] as int? ?? 20,
      prevPageUrl: json['prev_page_url'] as String?,
      to: json['to'] as int? ?? 0,
      total: json['total'] as int? ?? 0,
    );
  }

  @override
  List<Object?> get props => [
        currentPage,
        data,
        firstPageUrl,
        from,
        lastPage,
        lastPageUrl,
        nextPageUrl,
        path,
        perPage,
        prevPageUrl,
        to,
        total,
      ];
}

/// Vocabulary data từ API
class VocabularyData extends Equatable {
  final int id;
  final int topicId;
  final String word;
  final String phonetic;
  final String pinyin;
  final String simplified;
  final String traditional;
  final String partOfSpeech;
  final String meaning;
  final String meaningVi;
  final String meaningZh;
  final String exampleSentence;
  final String exampleTranslation;
  final String exampleHighlight;
  final String definition;
  final String radicalInfo;
  final int strokeCount;
  final String tonePattern;
  final List<String> relatedWords;
  final List<String> similarChars;
  final List<String>? sentences;
  final String? pronunciationAudio;
  final String? imageUrl;
  final String level;
  final String createdAt;
  final String updatedAt;

  const VocabularyData({
    required this.id,
    required this.topicId,
    required this.word,
    required this.phonetic,
    required this.pinyin,
    required this.simplified,
    required this.traditional,
    required this.partOfSpeech,
    required this.meaning,
    required this.meaningVi,
    required this.meaningZh,
    required this.exampleSentence,
    required this.exampleTranslation,
    required this.exampleHighlight,
    required this.definition,
    required this.radicalInfo,
    required this.strokeCount,
    required this.tonePattern,
    required this.relatedWords,
    required this.similarChars,
    this.sentences,
    this.pronunciationAudio,
    this.imageUrl,
    required this.level,
    required this.createdAt,
    required this.updatedAt,
  });

  factory VocabularyData.fromJson(Map<String, dynamic> json) {
    return VocabularyData(
      id: json['id'] as int,
      topicId: json['topic_id'] as int,
      word: json['word'] as String? ?? '',
      phonetic: json['phonetic'] as String? ?? '',
      pinyin: json['pinyin'] as String? ?? '',
      simplified: json['simplified'] as String? ?? '',
      traditional: json['traditional'] as String? ?? '',
      partOfSpeech: json['part_of_speech'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      meaningVi: json['meaning_vi'] as String? ?? '',
      meaningZh: json['meaning_zh'] as String? ?? '',
      exampleSentence: json['example_sentence'] as String? ?? '',
      exampleTranslation: json['example_translation'] as String? ?? '',
      exampleHighlight: json['example_highlight'] as String? ?? '',
      definition: json['definition'] as String? ?? '',
      radicalInfo: json['radical_info'] as String? ?? '',
      strokeCount: json['stroke_count'] as int? ?? 0,
      tonePattern: json['tone_pattern'] as String? ?? '',
      relatedWords: (json['related_words'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      similarChars: (json['similar_chars'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
      sentences: (json['sentences'] as List<dynamic>?)?.map((e) => e.toString()).toList(),
      pronunciationAudio: json['pronunciation_audio'] as String?,
      imageUrl: json['image_url'] as String?,
      level: json['level'] as String? ?? '',
      createdAt: json['created_at'] as String? ?? '',
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }

  @override
  List<Object?> get props => [
        id,
        topicId,
        word,
        phonetic,
        pinyin,
        simplified,
        traditional,
        partOfSpeech,
        meaning,
        meaningVi,
        meaningZh,
        exampleSentence,
        exampleTranslation,
        exampleHighlight,
        definition,
        radicalInfo,
        strokeCount,
        tonePattern,
        relatedWords,
        similarChars,
        sentences,
        pronunciationAudio,
        imageUrl,
        level,
        createdAt,
        updatedAt,
      ];
}

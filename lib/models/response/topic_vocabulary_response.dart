import '../entities/topic.dart';
import '../entities/vocabulary.dart';

/// Response model cho API GET /api/topics/by-topic-id/:topicId
class TopicVocabularyResponse {
  final bool success;
  final String language;
  final Topic topic;
  final int vocabularyCount;
  final List<Vocabulary> vocabularies;
  final String? message;

  const TopicVocabularyResponse({
    required this.success,
    required this.language,
    required this.topic,
    required this.vocabularyCount,
    required this.vocabularies,
    this.message,
  });

  factory TopicVocabularyResponse.fromJson(Map<String, dynamic> json) {
    return TopicVocabularyResponse(
      success: json['success'] as bool,
      language: json['language'] as String,
      topic: Topic.fromJson({
        'topicId': json['topic']['topicId'],
        'name': json['topic']['name'],
        'nameZh': json['topic']['nameZh'],
        'description': json['topic']['description'],
        'category': json['topic']['category'],
        'imageUrl': json['topic']['imageUrl'],
        'isActive': json['topic']['isActive'],
        'sortOrder': json['topic']['sortOrder'],
        'createdAt': json['topic']['createdAt'],
        'updatedAt': json['topic']['updatedAt'],
      }),
      vocabularyCount: json['vocabularyCount'] as int,
      vocabularies: (json['vocabularies'] as List)
          .map((v) => Vocabulary.fromJson({
                '_id': v['_id'],
                'id': v['_id'],
                'word': v['word'],
                'phonetic': v['phonetic'],
                'pinyin': v['pinyin'],
                'simplified': v['simplified'],
                'traditional': v['traditional'],
                'part_of_speech': v['partOfSpeech'],
                'meaning': v['meaning'],
                'meaning_vi': v['meaningVi'],
                'meaning_zh': v['meaningZh'],
                'example_sentence': v['exampleSentence'],
                'example_translation': v['exampleTranslation'],
                'example_highlight': v['exampleHighlight'],
                'definition': v['definition'],
                'radical_info': v['radicalInfo'],
                'stroke_count': v['strokeCount'],
                'tone_pattern': v['tonePattern'],
                'related_words': v['relatedWords'],
                'similar_chars': v['similarChars'],
                'pronunciation_audio': v['pronunciationAudio'],
                'image_url': v['imageUrl'],
                'level': v['level'],
                'created_at': v['createdAt'],
                'updated_at': v['updatedAt'],
                'synonyms': v['synonyms'],
                'antonyms': v['antonyms'],
              }))
          .toList(),
      message: json['message'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'language': language,
      'topic': {
        'topicId': topic.topicId,
        'name': topic.name,
        'description': topic.description,
        'imageUrl': topic.imageUrl,
        'isActive': topic.isActive,
        'sortOrder': topic.sortOrder,
        'createdAt': topic.createdAt?.toIso8601String(),
        'updatedAt': topic.updatedAt?.toIso8601String(),
      },
      'vocabularyCount': vocabularyCount,
      'vocabularies': vocabularies.map((v) => v.toJson()).toList(),
      'message': message,
    };
  }
}

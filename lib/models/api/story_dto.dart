import '../entities/story.dart';

/// DTO (Data Transfer Object) cho Story từ API
/// Chịu trách nhiệm serialize/deserialize JSON
class StoryDto {
  final int id;
  final String slug;
  final String titleEnglish;
  final String titleChinese;
  final String? audioUrl;
  final String? imageUrl;
  final String? tags;
  final String hskLevel;
  final String? storyUrl;
  final String chineseText;
  final String pinyinText;
  final String? contentHtml;
  final String? createdAt;
  final String? updatedAt;

  StoryDto({
    required this.id,
    required this.slug,
    required this.titleEnglish,
    required this.titleChinese,
    this.audioUrl,
    this.imageUrl,
    this.tags,
    required this.hskLevel,
    this.storyUrl,
    required this.chineseText,
    required this.pinyinText,
    this.contentHtml,
    this.createdAt,
    this.updatedAt,
  });

  /// Convert từ JSON sang DTO
  factory StoryDto.fromJson(Map<String, dynamic> json) {
    // Safely handle potentially malformed HTML content
    String? safeContentHtml;
    try {
      safeContentHtml = json['content_html'] as String?;
      // If content_html exists but causes issues, we'll catch it
      if (safeContentHtml != null && safeContentHtml.isNotEmpty) {
        // Validate it's parseable by attempting basic operations
        safeContentHtml.codeUnits; // This will throw if string is malformed
      }
    } catch (e) {
      // If content_html is malformed, set to null
      safeContentHtml = null;
    }

    return StoryDto(
      id: json['id'] as int,
      slug: json['slug'] as String,
      titleEnglish: json['title_english'] as String,
      titleChinese: json['title_chinese'] as String? ?? '',
      audioUrl: json['audio_url'] as String?,
      imageUrl: json['image_url'] as String?,
      tags: json['tags'] as String?,
      hskLevel: json['hsk_level'] as String? ?? 'HSK1',
      storyUrl: json['story_url'] as String?,
      chineseText: json['chinese_text'] as String? ?? '',
      pinyinText: json['pinyin_text'] as String? ?? '',
      contentHtml: safeContentHtml,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );
  }

  /// Convert từ DTO sang Entity
  Story toEntity() {
    return Story(
      id: id,
      slug: slug,
      titleEnglish: titleEnglish,
      titleChinese: titleChinese,
      audioUrl: audioUrl,
      imageUrl: imageUrl,
      tags: tags,
      hskLevel: hskLevel,
      storyUrl: storyUrl,
      chineseText: chineseText,
      pinyinText: pinyinText,
      contentHtml: contentHtml,
      createdAt: createdAt != null ? DateTime.tryParse(createdAt!) : null,
      updatedAt: updatedAt != null ? DateTime.tryParse(updatedAt!) : null,
    );
  }

  /// Convert sang JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'slug': slug,
      'title_english': titleEnglish,
      'title_chinese': titleChinese,
      'audio_url': audioUrl,
      'image_url': imageUrl,
      'tags': tags,
      'hsk_level': hskLevel,
      'story_url': storyUrl,
      'chinese_text': chineseText,
      'pinyin_text': pinyinText,
      'content_html': contentHtml,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

import 'package:equatable/equatable.dart';

/// Entity đại diện cho một Story trong Clean Architecture
/// Đây là domain model, không phụ thuộc vào API response
class Story extends Equatable {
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
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Story({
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

  /// Lấy danh sách tags dưới dạng List
  List<String> get tagList {
    if (tags == null || tags!.isEmpty) return [];
    return tags!.split(',').map((e) => e.trim()).toList();
  }

  /// Lấy HSK level number (1-6)
  int get hskLevelNumber {
    final match = RegExp(r'\d+').firstMatch(hskLevel);
    return match != null ? int.parse(match.group(0)!) : 1;
  }

  Story copyWith({
    int? id,
    String? slug,
    String? titleEnglish,
    String? titleChinese,
    String? audioUrl,
    String? imageUrl,
    String? tags,
    String? hskLevel,
    String? storyUrl,
    String? chineseText,
    String? pinyinText,
    String? contentHtml,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Story(
      id: id ?? this.id,
      slug: slug ?? this.slug,
      titleEnglish: titleEnglish ?? this.titleEnglish,
      titleChinese: titleChinese ?? this.titleChinese,
      audioUrl: audioUrl ?? this.audioUrl,
      imageUrl: imageUrl ?? this.imageUrl,
      tags: tags ?? this.tags,
      hskLevel: hskLevel ?? this.hskLevel,
      storyUrl: storyUrl ?? this.storyUrl,
      chineseText: chineseText ?? this.chineseText,
      pinyinText: pinyinText ?? this.pinyinText,
      contentHtml: contentHtml ?? this.contentHtml,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        slug,
        titleEnglish,
        titleChinese,
        audioUrl,
        imageUrl,
        tags,
        hskLevel,
        storyUrl,
        chineseText,
        pinyinText,
        contentHtml,
        createdAt,
        updatedAt,
      ];
}

import 'package:equatable/equatable.dart';

/// Domain entity for Topic
/// Represents a topic/lesson within a HSK level
/// This is the domain model used throughout the app, separated from API response
class TopicEntity extends Equatable {
  final int id;
  final String name;
  final String nameZh;
  final String description;
  final String? imageUrl;
  final bool isActive;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  // Additional computed/UI properties
  final int vocabularyCount;
  final double progress;
  final bool isCompleted;
  final bool isLocked;

  const TopicEntity({
    required this.id,
    required this.name,
    required this.nameZh,
    required this.description,
    this.imageUrl,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
    this.vocabularyCount = 0,
    this.progress = 0.0,
    this.isCompleted = false,
    this.isLocked = false,
  });

  /// Create entity from API response data
  factory TopicEntity.fromApi({
    required int id,
    required String name,
    required String nameZh,
    required String description,
    String? imageUrl,
    required bool isActive,
    required int sortOrder,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) {
    return TopicEntity(
      id: id,
      name: name,
      nameZh: nameZh,
      description: description,
      imageUrl: imageUrl,
      isActive: isActive,
      sortOrder: sortOrder,
      createdAt: createdAt,
      updatedAt: updatedAt,
      vocabularyCount: _estimateVocabularyCount(sortOrder),
      progress: 0.0,
      isCompleted: false,
      isLocked: false,
    );
  }

  /// Estimate vocabulary count based on sort order (can be replaced with real data)
  static int _estimateVocabularyCount(int sortOrder) {
    // Default estimation: 20-50 words per topic
    return 20 + (sortOrder * 5);
  }

  TopicEntity copyWith({
    int? id,
    String? name,
    String? nameZh,
    String? description,
    String? imageUrl,
    bool? isActive,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? vocabularyCount,
    double? progress,
    bool? isCompleted,
    bool? isLocked,
  }) {
    return TopicEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      nameZh: nameZh ?? this.nameZh,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      vocabularyCount: vocabularyCount ?? this.vocabularyCount,
      progress: progress ?? this.progress,
      isCompleted: isCompleted ?? this.isCompleted,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        nameZh,
        description,
        imageUrl,
        isActive,
        sortOrder,
        createdAt,
        updatedAt,
        vocabularyCount,
        progress,
        isCompleted,
        isLocked,
      ];
}

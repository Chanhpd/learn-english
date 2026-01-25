import 'package:equatable/equatable.dart';

class Topic extends Equatable {
  final int topicId;
  final String name;
  final String? nameZh; // Tên tiếng Trung
  final String description;
  final int? category; // Category ID
  final String? imageUrl;
  final bool isActive;
  final int sortOrder;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Topic({
    required this.topicId,
    required this.name,
    this.nameZh,
    required this.description,
    this.category,
    this.imageUrl,
    required this.isActive,
    required this.sortOrder,
    this.createdAt,
    this.updatedAt,
  });

  factory Topic.fromJson(Map<String, dynamic> json) {
    return Topic(
      topicId: (json['topic_id'] as int?) ?? (json['topicId'] as int?) ?? 0,
      name: json['name'] as String? ?? '',
      nameZh: json['name_zh'] as String? ?? json['nameZh'] as String?,
      description: json['description'] as String? ?? '',
      category: json['category'] as int?,
      imageUrl: json['image_url'] as String? ?? json['imageUrl'] as String?,
      isActive: json['is_active'] as bool? ?? json['isActive'] as bool? ?? true,
      sortOrder: json['sort_order'] as int? ?? json['sortOrder'] as int? ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : (json['createdAt'] != null
              ? DateTime.parse(json['createdAt'] as String)
              : null),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : (json['updatedAt'] != null
              ? DateTime.parse(json['updatedAt'] as String)
              : null),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'topic_id': topicId,
      'name': name,
      'name_zh': nameZh,
      'description': description,
      'category': category,
      'image_url': imageUrl,
      'is_active': isActive,
      'sort_order': sortOrder,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    topicId,
    name,
    nameZh,
    description,
    category,
    imageUrl,
    isActive,
    sortOrder,
    createdAt,
    updatedAt,
  ];
}

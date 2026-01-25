import 'package:equatable/equatable.dart';

/// Response model for Topics by Level API
/// Endpoint: GET /api/topics?level=HSK1
/// 
/// Example response:
/// {
///   "success": true,
///   "language": "en",
///   "data": [
///     {
///       "id": 1,
///       "name": "Basic Greetings",
///       "name_zh": "问候语",
///       "description": "Basic greetings and self-introductions in Chinese",
///       "image_url": "https://example.com/images/greetings.jpg",
///       "is_active": true,
///       "sort_order": 1,
///       "created_at": "2025-11-09T09:58:10.000000Z",
///       "updated_at": "2025-11-09T09:58:10.000000Z"
///     }
///   ]
/// }
class TopicListResponse extends Equatable {
  final bool success;
  final String language;
  final List<TopicData> data;

  const TopicListResponse({
    required this.success,
    required this.language,
    required this.data,
  });

  factory TopicListResponse.fromJson(Map<String, dynamic> json) {
    return TopicListResponse(
      success: json['success'] as bool? ?? false,
      language: json['language'] as String? ?? 'en',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => TopicData.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'language': language,
      'data': data.map((item) => item.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [success, language, data];
}

/// Topic data model from API
/// Represents a single topic in the response
class TopicData extends Equatable {
  final int id;
  final String name;
  final String nameZh;
  final String description;
  final String? imageUrl;
  final bool isActive;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  const TopicData({
    required this.id,
    required this.name,
    required this.nameZh,
    required this.description,
    this.imageUrl,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TopicData.fromJson(Map<String, dynamic> json) {
    return TopicData(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      nameZh: json['name_zh'] as String? ?? '',
      description: json['description'] as String? ?? '',
      imageUrl: json['image_url'] as String?,
      isActive: json['is_active'] as bool? ?? true,
      sortOrder: json['sort_order'] as int? ?? 0,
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
      'name': name,
      'name_zh': nameZh,
      'description': description,
      'image_url': imageUrl,
      'is_active': isActive,
      'sort_order': sortOrder,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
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
      ];
}

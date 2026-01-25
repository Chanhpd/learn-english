import 'package:equatable/equatable.dart';

/// Response model for subcategories API
/// Endpoint: GET /api/categories/:categoryId/subcategories
class SubcategoriesResponse extends Equatable {
  final bool success;
  final int count;
  final String language;
  final List<SubcategoryData> data;

  const SubcategoriesResponse({
    required this.success,
    required this.count,
    required this.language,
    required this.data,
  });

  factory SubcategoriesResponse.fromJson(Map<String, dynamic> json) {
    return SubcategoriesResponse(
      success: json['success'] as bool? ?? false,
      count: json['count'] as int? ?? 0,
      language: json['language'] as String? ?? '',
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => SubcategoryData.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'count': count,
      'language': language,
      'data': data.map((item) => item.toJson()).toList(),
    };
  }

  @override
  List<Object?> get props => [success, count, language, data];
}

/// Subcategory data model (HSK level, etc.)
class SubcategoryData extends Equatable {
  final String id;
  final int categoryId;
  final String name;
  final String nameZh;
  final String description;
  final String parent;
  final bool isActive;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime updatedAt;

  const SubcategoryData({
    required this.id,
    required this.categoryId,
    required this.name,
    required this.nameZh,
    required this.description,
    required this.parent,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });

  factory SubcategoryData.fromJson(Map<String, dynamic> json) {
    return SubcategoryData(
      id: json['_id'] as String? ?? '',
      categoryId: json['categoryId'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      nameZh: json['nameZh'] as String? ?? '',
      description: json['description'] as String? ?? '',
      parent: json['parent'] as String? ?? '',
      isActive: json['isActive'] as bool? ?? true,
      sortOrder: json['sortOrder'] as int? ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'] as String)
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'categoryId': categoryId,
      'name': name,
      'nameZh': nameZh,
      'description': description,
      'parent': parent,
      'isActive': isActive,
      'sortOrder': sortOrder,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        id,
        categoryId,
        name,
        nameZh,
        description,
        parent,
        isActive,
        sortOrder,
        createdAt,
        updatedAt,
      ];
}

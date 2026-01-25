import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Domain entity for HSK Level
/// Represents a vocabulary learning level in the app
class HskLevelEntity extends Equatable {
  final String id; // MongoDB _id
  final int categoryId;
  final String code; // HSK1, HSK2, etc.
  final String name; // Display name (English)
  final String nameZh; // Chinese name
  final String description;
  final String parentId;
  final bool isActive;
  final int sortOrder;

  // UI-related properties (can be computed or stored)
  final Color? color;
  final Color? lightColor;
  final int lessonCount;
  final double progress;
  final bool isLocked;

  const HskLevelEntity({
    required this.id,
    required this.categoryId,
    required this.code,
    required this.name,
    required this.nameZh,
    required this.description,
    required this.parentId,
    this.isActive = true,
    this.sortOrder = 0,
    this.color,
    this.lightColor,
    this.lessonCount = 0,
    this.progress = 0.0,
    this.isLocked = false,
  });

  /// Create entity from API response
  factory HskLevelEntity.fromApi({
    required String id,
    required int categoryId,
    required String name,
    required String nameZh,
    required String description,
    required String parentId,
    required bool isActive,
    required int sortOrder,
  }) {
    // Extract code from name (e.g., "HSK 1" -> "HSK1")
    final code = name.replaceAll(' ', '');

    // Assign colors based on sort order
    final colorPair = _getColorForLevel(sortOrder);

    return HskLevelEntity(
      id: id,
      categoryId: categoryId,
      code: code,
      name: name,
      nameZh: nameZh,
      description: description,
      parentId: parentId,
      isActive: isActive,
      sortOrder: sortOrder,
      color: colorPair.$1,
      lightColor: colorPair.$2,
      lessonCount: _getLessonCountForLevel(sortOrder),
      progress: 0.0,
      isLocked: sortOrder > 3, // Lock levels above HSK3
    );
  }

  HskLevelEntity copyWith({
    String? id,
    int? categoryId,
    String? code,
    String? name,
    String? nameZh,
    String? description,
    String? parentId,
    bool? isActive,
    int? sortOrder,
    Color? color,
    Color? lightColor,
    int? lessonCount,
    double? progress,
    bool? isLocked,
  }) {
    return HskLevelEntity(
      id: id ?? this.id,
      categoryId: categoryId ?? this.categoryId,
      code: code ?? this.code,
      name: name ?? this.name,
      nameZh: nameZh ?? this.nameZh,
      description: description ?? this.description,
      parentId: parentId ?? this.parentId,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
      color: color ?? this.color,
      lightColor: lightColor ?? this.lightColor,
      lessonCount: lessonCount ?? this.lessonCount,
      progress: progress ?? this.progress,
      isLocked: isLocked ?? this.isLocked,
    );
  }

  /// Get color pair for level based on sort order
  static (Color, Color) _getColorForLevel(int sortOrder) {
    switch (sortOrder) {
      case 1:
        return (const Color(0xFF87CEEB), const Color(0xFFE3F2FD));
      case 2:
        return (const Color(0xFF64B5F6), const Color(0xFFE1F5FE));
      case 3:
        return (const Color(0xFF81C784), const Color(0xFFE8F5E9));
      case 4:
        return (const Color(0xFF4DB6AC), const Color(0xFFE0F2F1));
      case 5:
        return (const Color(0xFF9575CD), const Color(0xFFF3E5F5));
      case 6:
        return (const Color(0xFFBA68C8), const Color(0xFFF8E1F7));
      default:
        return (const Color(0xFF64B5F6), const Color(0xFFE1F5FE));
    }
  }

  /// Get estimated lesson count based on level
  static int _getLessonCountForLevel(int sortOrder) {
    switch (sortOrder) {
      case 1:
        return 15;
      case 2:
        return 20;
      case 3:
        return 30;
      case 4:
        return 40;
      case 5:
        return 50;
      case 6:
        return 60;
      default:
        return 20;
    }
  }

  @override
  List<Object?> get props => [
        id,
        categoryId,
        code,
        name,
        nameZh,
        description,
        parentId,
        isActive,
        sortOrder,
        color,
        lightColor,
        lessonCount,
        progress,
        isLocked,
      ];
}

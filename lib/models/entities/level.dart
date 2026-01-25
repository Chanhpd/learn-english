import 'package:equatable/equatable.dart';

class Level extends Equatable {
  final int levelId;
  final String name;
  final String code;
  final String description;
  final int difficultyOrder;
  final String color;
  final bool isActive;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Level({
    required this.levelId,
    required this.name,
    required this.code,
    required this.description,
    required this.difficultyOrder,
    required this.color,
    required this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      levelId: json['level_id'] as int,
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String,
      difficultyOrder: json['difficulty_order'] as int,
      color: json['color'] as String,
      isActive: json['is_active'] as bool,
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
      'level_id': levelId,
      'name': name,
      'code': code,
      'description': description,
      'difficulty_order': difficultyOrder,
      'color': color,
      'is_active': isActive,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
    levelId,
    name,
    code,
    description,
    difficultyOrder,
    color,
    isActive,
    createdAt,
    updatedAt,
  ];
}

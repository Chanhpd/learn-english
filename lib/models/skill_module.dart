import 'package:equatable/equatable.dart';

enum SkillType {
  listening,
  speaking,
  reading,
  writing,
}

class SkillModule extends Equatable {
  final String id;
  final SkillType skillType;
  final String iconEmoji;
  final int totalLessons;
  final int completedLessons;
  final double progress;
  final bool isLocked;
  final bool isCompleted;
  final List<String> keyFeatures;

  const SkillModule({
    required this.id,
    required this.skillType,
    required this.iconEmoji,
    required this.totalLessons,
    required this.completedLessons,
    required this.progress,
    required this.isLocked,
    required this.isCompleted,
    required this.keyFeatures,
  });

  @override
  List<Object> get props => [
        id,
        skillType,
        iconEmoji,
        totalLessons,
        completedLessons,
        progress,
        isLocked,
        isCompleted,
        keyFeatures,
      ];

  SkillModule copyWith({
    String? id,
    SkillType? skillType,
    String? iconEmoji,
    int? totalLessons,
    int? completedLessons,
    double? progress,
    bool? isLocked,
    bool? isCompleted,
    List<String>? keyFeatures,
  }) {
    return SkillModule(
      id: id ?? this.id,
      skillType: skillType ?? this.skillType,
      iconEmoji: iconEmoji ?? this.iconEmoji,
      totalLessons: totalLessons ?? this.totalLessons,
      completedLessons: completedLessons ?? this.completedLessons,
      progress: progress ?? this.progress,
      isLocked: isLocked ?? this.isLocked,
      isCompleted: isCompleted ?? this.isCompleted,
      keyFeatures: keyFeatures ?? this.keyFeatures,
    );
  }
}

import '../enums/mastery_level.dart';
import 'topic.dart';

/// User topic progress entity
class UserTopicProgress {
  final int id;
  final Topic topic;
  final int completedWords;
  final int totalWords;
  final double progressPercentage;
  final MasteryLevel masteryLevel;
  final DateTime lastStudiedAt;

  const UserTopicProgress({
    required this.id,
    required this.topic,
    required this.completedWords,
    required this.totalWords,
    required this.progressPercentage,
    required this.masteryLevel,
    required this.lastStudiedAt,
  });

  /// Create from JSON
  factory UserTopicProgress.fromJson(Map<String, dynamic> json) {
    return UserTopicProgress(
      id: json['id'] as int,
      topic: Topic.fromJson(json['topic'] as Map<String, dynamic>),
      completedWords: json['completed_words'] as int,
      totalWords: json['total_words'] as int,
      progressPercentage: (json['progress_percentage'] as num).toDouble(),
      masteryLevel: MasteryLevel.fromString(json['mastery_level'] as String),
      lastStudiedAt: DateTime.parse(json['last_studied_at'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'topic': topic.toJson(),
      'completed_words': completedWords,
      'total_words': totalWords,
      'progress_percentage': progressPercentage,
      'mastery_level': masteryLevel.value,
      'last_studied_at': lastStudiedAt.toIso8601String(),
    };
  }

  /// Copy with method
  UserTopicProgress copyWith({
    int? id,
    Topic? topic,
    int? completedWords,
    int? totalWords,
    double? progressPercentage,
    MasteryLevel? masteryLevel,
    DateTime? lastStudiedAt,
  }) {
    return UserTopicProgress(
      id: id ?? this.id,
      topic: topic ?? this.topic,
      completedWords: completedWords ?? this.completedWords,
      totalWords: totalWords ?? this.totalWords,
      progressPercentage: progressPercentage ?? this.progressPercentage,
      masteryLevel: masteryLevel ?? this.masteryLevel,
      lastStudiedAt: lastStudiedAt ?? this.lastStudiedAt,
    );
  }

  @override
  String toString() {
    return 'UserTopicProgress(id: $id, topic: ${topic.name}, progress: $completedWords/$totalWords, mastery: ${masteryLevel.displayName})';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserTopicProgress &&
        other.id == id &&
        other.topic == topic &&
        other.completedWords == completedWords &&
        other.totalWords == totalWords;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        topic.hashCode ^
        completedWords.hashCode ^
        totalWords.hashCode;
  }
}

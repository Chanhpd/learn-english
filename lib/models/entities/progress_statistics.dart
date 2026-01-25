/// Progress statistics entity
class ProgressStatistics {
  final int totalTopicsStarted;
  final int totalWordsLearned;
  final Map<String, int> masteryBreakdown;
  final List<RecentActivity> recentActivity;

  const ProgressStatistics({
    required this.totalTopicsStarted,
    required this.totalWordsLearned,
    required this.masteryBreakdown,
    required this.recentActivity,
  });

  /// Create from JSON
  factory ProgressStatistics.fromJson(Map<String, dynamic> json) {
    return ProgressStatistics(
      totalTopicsStarted: json['total_topics_started'] as int,
      totalWordsLearned: json['total_words_learned'] as int,
      masteryBreakdown: Map<String, int>.from(json['mastery_breakdown'] as Map),
      recentActivity: (json['recent_activity'] as List)
          .map((item) => RecentActivity.fromJson(item as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'total_topics_started': totalTopicsStarted,
      'total_words_learned': totalWordsLearned,
      'mastery_breakdown': masteryBreakdown,
      'recent_activity': recentActivity.map((item) => item.toJson()).toList(),
    };
  }

  @override
  String toString() {
    return 'ProgressStatistics(topics: $totalTopicsStarted, words: $totalWordsLearned)';
  }
}

/// Recent activity item
class RecentActivity {
  final String topicName;
  final String topicNameZh;
  final DateTime lastStudiedAt;
  final double progressPercentage;

  const RecentActivity({
    required this.topicName,
    required this.topicNameZh,
    required this.lastStudiedAt,
    required this.progressPercentage,
  });

  /// Create from JSON
  factory RecentActivity.fromJson(Map<String, dynamic> json) {
    return RecentActivity(
      topicName: json['topic_name'] as String,
      topicNameZh: json['topic_name_zh'] as String,
      lastStudiedAt: DateTime.parse(json['last_studied_at'] as String),
      progressPercentage: (json['progress_percentage'] as num).toDouble(),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'topic_name': topicName,
      'topic_name_zh': topicNameZh,
      'last_studied_at': lastStudiedAt.toIso8601String(),
      'progress_percentage': progressPercentage,
    };
  }
}

/// Saved vocabulary statistics
class SavedVocabularyStatistics {
  final int totalSaved;
  final int needReview;
  final int reviewedToday;
  final int savedThisWeek;
  final Map<String, int> byTopic;

  const SavedVocabularyStatistics({
    required this.totalSaved,
    required this.needReview,
    required this.reviewedToday,
    required this.savedThisWeek,
    required this.byTopic,
  });

  /// Create from JSON
  factory SavedVocabularyStatistics.fromJson(Map<String, dynamic> json) {
    return SavedVocabularyStatistics(
      totalSaved: json['total_saved'] as int,
      needReview: json['need_review'] as int,
      reviewedToday: json['reviewed_today'] as int,
      savedThisWeek: json['saved_this_week'] as int,
      byTopic: Map<String, int>.from(json['by_topic'] as Map),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'total_saved': totalSaved,
      'need_review': needReview,
      'reviewed_today': reviewedToday,
      'saved_this_week': savedThisWeek,
      'by_topic': byTopic,
    };
  }

  @override
  String toString() {
    return 'SavedVocabularyStatistics(total: $totalSaved, needReview: $needReview)';
  }
}

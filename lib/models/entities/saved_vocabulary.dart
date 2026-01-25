import 'vocabulary.dart';

/// Saved vocabulary entity
class SavedVocabulary {
  final int id;
  final Vocabulary vocabulary;
  final String? notes;
  final int reviewCount;
  final DateTime? lastReviewedAt;
  final DateTime createdAt;

  const SavedVocabulary({
    required this.id,
    required this.vocabulary,
    this.notes,
    required this.reviewCount,
    this.lastReviewedAt,
    required this.createdAt,
  });

  /// Create from JSON
  factory SavedVocabulary.fromJson(Map<String, dynamic> json) {
    return SavedVocabulary(
      id: json['id'] as int,
      vocabulary: Vocabulary.fromJson(json['vocabulary'] as Map<String, dynamic>),
      notes: json['notes'] as String?,
      reviewCount: json['review_count'] as int? ?? 0,
      lastReviewedAt: json['last_reviewed_at'] != null
          ? DateTime.parse(json['last_reviewed_at'] as String)
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'vocabulary': vocabulary.toJson(),
      'notes': notes,
      'review_count': reviewCount,
      'last_reviewed_at': lastReviewedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }

  /// Check if needs review (not reviewed in 3+ days)
  bool get needsReview {
    if (lastReviewedAt == null) return true;
    final daysSinceReview = DateTime.now().difference(lastReviewedAt!).inDays;
    return daysSinceReview >= 3;
  }

  /// Copy with method
  SavedVocabulary copyWith({
    int? id,
    Vocabulary? vocabulary,
    String? notes,
    int? reviewCount,
    DateTime? lastReviewedAt,
    DateTime? createdAt,
  }) {
    return SavedVocabulary(
      id: id ?? this.id,
      vocabulary: vocabulary ?? this.vocabulary,
      notes: notes ?? this.notes,
      reviewCount: reviewCount ?? this.reviewCount,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'SavedVocabulary(id: $id, word: ${vocabulary.word}, reviewCount: $reviewCount)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SavedVocabulary &&
        other.id == id &&
        other.vocabulary == vocabulary;
  }

  @override
  int get hashCode {
    return id.hashCode ^ vocabulary.hashCode;
  }
}

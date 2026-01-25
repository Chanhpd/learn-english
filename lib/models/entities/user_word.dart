import 'package:equatable/equatable.dart';
import 'vocabulary.dart';

/// Enum trạng thái học tập của từ vựng
enum WordStatus {
  newWord('new'),           // Từ mới chưa học
  learning('learning'),     // Đang học
  reviewing('reviewing'),   // Đang ôn tập
  mastered('mastered'),     // Đã thuộc
  needReview('need_review'); // Cần ôn lại

  final String value;
  const WordStatus(this.value);

  static WordStatus fromString(String value) {
    return WordStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => WordStatus.newWord,
    );
  }
}

/// Model quản lý tiến trình học của người dùng cho mỗi từ vựng
/// Hỗ trợ Spaced Repetition System (SRS)
class UserWord extends Equatable {
  final String id;
  final String userId;
  final Vocabulary vocabulary;
  
  // Trạng thái học tập
  final WordStatus status;
  
  // SRS (Spaced Repetition System)
  final DateTime? nextReviewAt;      // Thời gian ôn tập tiếp theo
  final int repetitionLevel;         // Cấp độ lặp lại (càng cao càng lâu cần ôn)
  
  // Thống kê
  final int timesSeen;               // Số lần đã xem từ
  final int timesCorrect;            // Số lần trả lời đúng
  final int timesWrong;              // Số lần trả lời sai
  final double correctRate;          // Tỷ lệ đúng (0.0 - 1.0)
  
  // Thời gian
  final DateTime? firstSeenAt;       // Lần đầu tiên xem từ
  final DateTime? lastReviewedAt;    // Lần cuối ôn tập
  final DateTime? masteredAt;        // Thời điểm thuộc từ
  
  // Flags
  final bool isFavorite;             // Đánh dấu yêu thích
  final bool isBookmarked;           // Đánh dấu để ôn lại
  
  // Metadata
  final DateTime createdAt;
  final DateTime updatedAt;

  const UserWord({
    required this.id,
    required this.userId,
    required this.vocabulary,
    this.status = WordStatus.newWord,
    this.nextReviewAt,
    this.repetitionLevel = 0,
    this.timesSeen = 0,
    this.timesCorrect = 0,
    this.timesWrong = 0,
    this.correctRate = 0.0,
    this.firstSeenAt,
    this.lastReviewedAt,
    this.masteredAt,
    this.isFavorite = false,
    this.isBookmarked = false,
    required this.createdAt,
    required this.updatedAt,
  });

  factory UserWord.fromJson(Map<String, dynamic> json) {
    return UserWord(
      id: json['id']?.toString() ?? '',
      userId: json['user_id']?.toString() ?? '',
      vocabulary: Vocabulary.fromJson(json['vocabulary'] as Map<String, dynamic>),
      status: WordStatus.fromString(json['status'] as String? ?? 'new'),
      nextReviewAt: json['next_review_at'] != null
          ? DateTime.parse(json['next_review_at'] as String)
          : null,
      repetitionLevel: json['repetition_level'] as int? ?? 0,
      timesSeen: json['times_seen'] as int? ?? 0,
      timesCorrect: json['times_correct'] as int? ?? 0,
      timesWrong: json['times_wrong'] as int? ?? 0,
      correctRate: (json['correct_rate'] as num?)?.toDouble() ?? 0.0,
      firstSeenAt: json['first_seen_at'] != null
          ? DateTime.parse(json['first_seen_at'] as String)
          : null,
      lastReviewedAt: json['last_reviewed_at'] != null
          ? DateTime.parse(json['last_reviewed_at'] as String)
          : null,
      masteredAt: json['mastered_at'] != null
          ? DateTime.parse(json['mastered_at'] as String)
          : null,
      isFavorite: json['is_favorite'] as bool? ?? false,
      isBookmarked: json['is_bookmarked'] as bool? ?? false,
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
      'user_id': userId,
      'vocabulary': vocabulary.toJson(),
      'status': status.value,
      'next_review_at': nextReviewAt?.toIso8601String(),
      'repetition_level': repetitionLevel,
      'times_seen': timesSeen,
      'times_correct': timesCorrect,
      'times_wrong': timesWrong,
      'correct_rate': correctRate,
      'first_seen_at': firstSeenAt?.toIso8601String(),
      'last_reviewed_at': lastReviewedAt?.toIso8601String(),
      'mastered_at': masteredAt?.toIso8601String(),
      'is_favorite': isFavorite,
      'is_bookmarked': isBookmarked,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  UserWord copyWith({
    String? id,
    String? userId,
    Vocabulary? vocabulary,
    WordStatus? status,
    DateTime? nextReviewAt,
    int? repetitionLevel,
    int? timesSeen,
    int? timesCorrect,
    int? timesWrong,
    double? correctRate,
    DateTime? firstSeenAt,
    DateTime? lastReviewedAt,
    DateTime? masteredAt,
    bool? isFavorite,
    bool? isBookmarked,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return UserWord(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      vocabulary: vocabulary ?? this.vocabulary,
      status: status ?? this.status,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      repetitionLevel: repetitionLevel ?? this.repetitionLevel,
      timesSeen: timesSeen ?? this.timesSeen,
      timesCorrect: timesCorrect ?? this.timesCorrect,
      timesWrong: timesWrong ?? this.timesWrong,
      correctRate: correctRate ?? this.correctRate,
      firstSeenAt: firstSeenAt ?? this.firstSeenAt,
      lastReviewedAt: lastReviewedAt ?? this.lastReviewedAt,
      masteredAt: masteredAt ?? this.masteredAt,
      isFavorite: isFavorite ?? this.isFavorite,
      isBookmarked: isBookmarked ?? this.isBookmarked,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  /// Tính toán thời gian ôn tập tiếp theo dựa trên SRS
  /// Interval tăng theo công thức: 1, 3, 7, 14, 30, 60, 120 ngày
  DateTime calculateNextReview() {
    final intervals = [1, 3, 7, 14, 30, 60, 120]; // days
    final level = repetitionLevel.clamp(0, intervals.length - 1);
    return DateTime.now().add(Duration(days: intervals[level]));
  }

  /// Cập nhật sau khi trả lời đúng
  UserWord onCorrectAnswer() {
    final newTimesSeen = timesSeen + 1;
    final newTimesCorrect = timesCorrect + 1;
    final newCorrectRate = newTimesCorrect / newTimesSeen;
    final newRepetitionLevel = repetitionLevel + 1;
    
    // Chuyển sang mastered nếu đạt điều kiện
    final newStatus = newCorrectRate >= 0.8 && newTimesSeen >= 5
        ? WordStatus.mastered
        : WordStatus.learning;

    return copyWith(
      timesSeen: newTimesSeen,
      timesCorrect: newTimesCorrect,
      correctRate: newCorrectRate,
      repetitionLevel: newRepetitionLevel,
      status: newStatus,
      lastReviewedAt: DateTime.now(),
      nextReviewAt: calculateNextReview(),
      masteredAt: newStatus == WordStatus.mastered ? DateTime.now() : masteredAt,
      updatedAt: DateTime.now(),
    );
  }

  /// Cập nhật sau khi trả lời sai
  UserWord onWrongAnswer() {
    final newTimesSeen = timesSeen + 1;
    final newTimesWrong = timesWrong + 1;
    final newCorrectRate = timesCorrect / newTimesSeen;
    // Reset lại level về 0 nếu trả lời sai
    final newRepetitionLevel = 0;

    return copyWith(
      timesSeen: newTimesSeen,
      timesWrong: newTimesWrong,
      correctRate: newCorrectRate,
      repetitionLevel: newRepetitionLevel,
      status: WordStatus.needReview,
      lastReviewedAt: DateTime.now(),
      nextReviewAt: DateTime.now(), // Ôn lại ngay
      updatedAt: DateTime.now(),
    );
  }

  /// Đánh dấu yêu thích
  UserWord toggleFavorite() {
    return copyWith(
      isFavorite: !isFavorite,
      updatedAt: DateTime.now(),
    );
  }

  /// Đánh dấu bookmark để ôn lại
  UserWord toggleBookmark() {
    return copyWith(
      isBookmarked: !isBookmarked,
      updatedAt: DateTime.now(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        vocabulary,
        status,
        nextReviewAt,
        repetitionLevel,
        timesSeen,
        timesCorrect,
        timesWrong,
        correctRate,
        firstSeenAt,
        lastReviewedAt,
        masteredAt,
        isFavorite,
        isBookmarked,
        createdAt,
        updatedAt,
      ];
}

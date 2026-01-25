/// Mastery level enum
enum MasteryLevel {
  beginner('beginner', 'Beginner'),
  intermediate('intermediate', 'Intermediate'),
  advanced('advanced', 'Advanced'),
  mastered('mastered', 'Mastered');

  final String value;
  final String displayName;

  const MasteryLevel(this.value, this.displayName);

  /// Create from string value
  static MasteryLevel fromString(String value) {
    return MasteryLevel.values.firstWhere(
      (level) => level.value == value.toLowerCase(),
      orElse: () => MasteryLevel.beginner,
    );
  }

  /// Get progress percentage range for this level
  (int min, int max) get progressRange {
    switch (this) {
      case MasteryLevel.beginner:
        return (0, 39);
      case MasteryLevel.intermediate:
        return (40, 69);
      case MasteryLevel.advanced:
        return (70, 89);
      case MasteryLevel.mastered:
        return (90, 100);
    }
  }

  /// Get color for this mastery level
  String get colorHex {
    switch (this) {
      case MasteryLevel.beginner:
        return '#9E9E9E'; // Gray
      case MasteryLevel.intermediate:
        return '#2196F3'; // Blue
      case MasteryLevel.advanced:
        return '#9C27B0'; // Purple
      case MasteryLevel.mastered:
        return '#4CAF50'; // Green
    }
  }
}

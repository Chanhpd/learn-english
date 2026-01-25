class VocabTopic {
  final int id;
  final String title;
  final String description;
  final String imageUrl;
  final int wordAmount;
  final int wordLearnedAmount;
  final int topicAmount;

  VocabTopic({
    required this.id,
    required this.title,
    this.description = "",
    this.imageUrl = "",
    this.wordAmount = 0,
    this.wordLearnedAmount = 0,
    this.topicAmount = 0,
  });
}

class NotificationEntity {
  final String id;
  final String title;
  final String description;
  final bool isNew;
  final String icon;

  NotificationEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.isNew,
    required this.icon,
  });
}
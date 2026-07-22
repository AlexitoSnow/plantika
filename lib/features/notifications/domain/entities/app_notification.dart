class AppNotification {
  final String id;
  final String title;
  final String message;
  final String timeAgo;
  final String iconEmoji;
  final bool isUnread;

  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.iconEmoji,
    this.isUnread = true,
  });
}

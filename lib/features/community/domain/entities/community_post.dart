class CommunityPost {
  final String id;
  final String authorName;
  final String authorAvatar;
  final String timeAgo;
  final String contentText;
  final String? mediaEmoji;
  final int likesCount;
  final int commentsCount;
  final int sharesCount;

  const CommunityPost({
    required this.id,
    required this.authorName,
    required this.authorAvatar,
    required this.timeAgo,
    required this.contentText,
    this.mediaEmoji,
    required this.likesCount,
    required this.commentsCount,
    required this.sharesCount,
  });
}

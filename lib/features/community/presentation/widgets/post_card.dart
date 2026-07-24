import 'package:flutter/material.dart';
import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/community/domain/domain.dart';

class PostCard extends StatelessWidget {
  const PostCard({required this.post, super.key});

  final CommunityPost post;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(20),
      ),
      child: Padding(
        padding: const .all(16),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 12,
          children: [
            // Author Header
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.primaryLight.withValues(
                    alpha: 0.4,
                  ),
                  radius: 20,
                  child: Text(
                    post.authorAvatar,
                    style: const TextStyle(fontSize: 20),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        post.authorName,
                        style: const TextStyle(
                          fontWeight: .bold,
                          fontSize: 15,
                          color: AppColors.primaryDark,
                        ),
                      ),
                      Text(
                        post.timeAgo,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),

            // Text Content
            Text(
              post.contentText,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.onSurface,
                height: 1.3,
              ),
            ),

            // Optional Media Container
            if (post.imageUrl != null) ...[
              ClipRRect(
                borderRadius: .circular(16),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: AppColors.background.withValues(alpha: 0.5),
                  ),
                  child: SizedBox(
                    width: .infinity,
                    height: 200,
                    child: Center(
                      child: Image.asset(
                        post.imageUrl!,
                        fit: .contain,
                        width: .infinity,
                        height: 200,
                      ),
                    ),
                  ),
                ),
              ),
            ],

            const Divider(color: AppColors.primaryLightVariant, height: 16),

            // Action Metrics (Likes, Comments, Shares)
            Row(
              spacing: 20,
              children: [
                _PostActionMetric(
                  icon: Icons.favorite_border,
                  count: post.likesCount,
                ),
                _PostActionMetric(
                  icon: Icons.chat_bubble_outline,
                  count: post.commentsCount,
                ),
                _PostActionMetric(
                  icon: Icons.share_outlined,
                  count: post.sharesCount,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PostActionMetric extends StatelessWidget {
  const _PostActionMetric({required this.icon, required this.count});

  final IconData icon;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 6,
      children: [
        Icon(icon, size: 18, color: Colors.grey[600]),
        Text(
          '$count',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.grey[700],
          ),
        ),
      ],
    );
  }
}

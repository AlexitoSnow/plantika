import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:plantika/core/themes/app_theme.dart';
import 'package:plantika/features/community/presentation/providers/community_provider.dart';
import 'package:plantika/features/community/presentation/widgets/widgets.dart';

class CommunityView extends ConsumerWidget {
  const CommunityView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final posts = ref.watch(communityPostsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header Bar
            DecoratedBox(
              decoration: const BoxDecoration(color: AppColors.primaryDark),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Row(
                  children: const [
                    Text(
                      'Comunidad',
                      style: TextStyle(
                        color: AppColors.onPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Posts List
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: posts.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return PostCard(post: posts[index]);
                },
              ),
            ),

            // Bottom Input Field ("Escribir un post...")
            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                readOnly: true,
                decoration: InputDecoration(
                  hintText: 'Escribir un post...',
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  prefixIcon: const Icon(Icons.edit_note, color: Colors.grey),
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

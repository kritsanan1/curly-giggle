import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/app_theme.dart';

class CommentsScreen extends ConsumerWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 768;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(isMobile ? 16 : 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            const Text(
              'Social Comments',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'View and respond to comments on your posts',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Filter and Sort
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: 'all',
                          isExpanded: true,
                          items: const [
                            DropdownMenuItem(value: 'all', child: Text('All Posts')),
                            DropdownMenuItem(value: 'recent', child: Text('Recent Posts')),
                            DropdownMenuItem(value: 'popular', child: Text('Popular Posts')),
                          ],
                          onChanged: (value) {},
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: 'newest',
                          isExpanded: true,
                          items: const [
                            DropdownMenuItem(value: 'newest', child: Text('Newest First')),
                            DropdownMenuItem(value: 'oldest', child: Text('Oldest First')),
                          ],
                          onChanged: (value) {},
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Comments List
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 5,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                return _buildCommentCard(
                  postTitle: 'Our latest product launch is here!',
                  platform: index.isEven ? 'Facebook' : 'Instagram',
                  commenter: 'User ${index + 1}',
                  comment: 'This looks amazing! Can\'t wait to try it out.',
                  time: '${index + 1}h ago',
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentCard({
    required String postTitle,
    required String platform,
    required String commenter,
    required String comment,
    required String time,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Info
            Row(
              children: [
                Chip(
                  avatar: Icon(
                    AppTheme.getSocialMediaIcon(platform),
                    size: 16,
                    color: AppTheme.getSocialMediaColor(platform),
                  ),
                  label: Text(
                    platform.toUpperCase(),
                    style: const TextStyle(fontSize: 11),
                  ),
                  backgroundColor: AppTheme.getSocialMediaColor(platform)
                      .withValues(alpha: 0.1),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    postTitle,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),

            // Comment
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: AppTheme.primaryColor.withValues(alpha: 0.1),
                  child: Text(
                    commenter[0],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            commenter,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            time,
                            style: TextStyle(
                              fontSize: 12,
                              color: AppTheme.textSecondary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        comment,
                        style: const TextStyle(fontSize: 14),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.reply, size: 16),
                            label: const Text('Reply'),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.favorite_border, size: 16),
                            label: const Text('Like'),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

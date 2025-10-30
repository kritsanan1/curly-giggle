import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/app_theme.dart';

class MessagesScreen extends ConsumerWidget {
  const MessagesScreen({super.key});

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
              'Social Messages',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Manage messages from all your social media accounts',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Platform Filter
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Wrap(
                  spacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: true,
                      onSelected: (selected) {},
                    ),
                    FilterChip(
                      label: const Text('Facebook'),
                      onSelected: (selected) {},
                    ),
                    FilterChip(
                      label: const Text('Instagram'),
                      onSelected: (selected) {},
                    ),
                    FilterChip(
                      label: const Text('Twitter'),
                      onSelected: (selected) {},
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Messages List
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    _buildMessageItem(
                      'John Doe',
                      'Hey! Love your recent post about...',
                      'Facebook',
                      '2h ago',
                      true,
                    ),
                    const Divider(height: 24),
                    _buildMessageItem(
                      'Jane Smith',
                      'Can you share more details about...',
                      'Instagram',
                      '5h ago',
                      true,
                    ),
                    const Divider(height: 24),
                    _buildMessageItem(
                      'Mike Johnson',
                      'Thanks for the quick response!',
                      'Twitter',
                      '1d ago',
                      false,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageItem(
    String sender,
    String message,
    String platform,
    String time,
    bool unread,
  ) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(8),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            Stack(
              children: [
                CircleAvatar(
                  radius: 24,
                  backgroundColor: AppTheme.getSocialMediaColor(platform)
                      .withValues(alpha: 0.2),
                  child: Icon(
                    AppTheme.getSocialMediaIcon(platform),
                    color: AppTheme.getSocialMediaColor(platform),
                  ),
                ),
                if (unread)
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 12,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: AppTheme.errorColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        sender,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: unread ? FontWeight.w600 : FontWeight.w400,
                          color: AppTheme.textPrimary,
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
                    message,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      color: unread
                          ? AppTheme.textPrimary
                          : AppTheme.textSecondary,
                      fontWeight: unread ? FontWeight.w500 : FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

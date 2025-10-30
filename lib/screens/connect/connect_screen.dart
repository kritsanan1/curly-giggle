import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../config/app_theme.dart';
import '../../config/app_constants.dart';

class ConnectScreen extends ConsumerWidget {
  const ConnectScreen({super.key});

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
              'Connect Social Accounts',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppTheme.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Link your social media accounts to start posting',
              style: TextStyle(
                fontSize: 16,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 24),

            // Connected Accounts
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: AppConstants.socialPlatforms.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final platform = AppConstants.socialPlatforms[index];
                final isConnected = index < 3; // Mock: first 3 are connected
                
                return _buildSocialAccountCard(
                  platform: platform,
                  isConnected: isConnected,
                  username: isConnected ? '@yourhandle_$platform' : null,
                  onTap: () {
                    _handleConnect(context, platform, isConnected);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialAccountCard({
    required String platform,
    required bool isConnected,
    String? username,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              // Platform Icon
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: AppTheme.getSocialMediaColor(platform)
                      .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  AppTheme.getSocialMediaIcon(platform),
                  color: AppTheme.getSocialMediaColor(platform),
                  size: 28,
                ),
              ),
              const SizedBox(width: 16),
              
              // Platform Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      platform[0].toUpperCase() + platform.substring(1),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isConnected ? username! : 'Not connected',
                      style: TextStyle(
                        fontSize: 14,
                        color: isConnected
                            ? AppTheme.successColor
                            : AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Status/Action
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: isConnected
                      ? AppTheme.successColor.withValues(alpha: 0.1)
                      : AppTheme.primaryColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      isConnected ? Icons.check_circle : Icons.add_circle_outline,
                      size: 16,
                      color: isConnected
                          ? AppTheme.successColor
                          : AppTheme.primaryColor,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isConnected ? 'Connected' : 'Connect',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: isConnected
                            ? AppTheme.successColor
                            : AppTheme.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleConnect(BuildContext context, String platform, bool isConnected) {
    if (isConnected) {
      // Show disconnect dialog
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Disconnect Account'),
          content: Text('Are you sure you want to disconnect your $platform account?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('$platform disconnected'),
                    backgroundColor: AppTheme.warningColor,
                  ),
                );
              },
              child: const Text('Disconnect'),
            ),
          ],
        ),
      );
    } else {
      // Show connect dialog/webview
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Opening $platform authentication...'),
          backgroundColor: AppTheme.infoColor,
        ),
      );
    }
  }
}

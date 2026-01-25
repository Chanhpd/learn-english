import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../commons/app_colors.dart';
import '../../../commons/app_themes.dart';
import '../../../models/entities/chat_message.dart';

/// Widget to display a chat history item
/// Shows user message and bot response in a card
class ChatHistoryItem extends StatelessWidget {
  final ChatMessage chatMessage;
  final VoidCallback? onDelete;

  const ChatHistoryItem({
    super.key,
    required this.chatMessage,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppThemes.spacing12),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppThemes.spacing16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with timestamp and delete button
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _formatTimestamp(chatMessage.createdAt!),
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                if (onDelete != null)
                  IconButton(
                    icon: const Icon(
                      Icons.delete_outline,
                      size: 20,
                    ),
                    color: AppColors.error,
                    onPressed: onDelete,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
              ],
            ),
            const SizedBox(height: AppThemes.spacing8),

            // Language indicator
            if (chatMessage.language != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: _getLanguageColor(chatMessage.language!),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _getLanguageLabel(chatMessage.language!),
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            const SizedBox(height: AppThemes.spacing12),

            // User message
            Container(
              padding: const EdgeInsets.all(AppThemes.spacing12),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.person,
                    size: 16,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: AppThemes.spacing8),
                  Expanded(
                    child: Text(
                      chatMessage.message,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppThemes.spacing8),

            // Bot response
            Container(
              padding: const EdgeInsets.all(AppThemes.spacing12),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.psychology,
                    size: 16,
                    color: AppColors.accent,
                  ),
                  const SizedBox(width: AppThemes.spacing8),
                  Expanded(
                    child: Text(
                      chatMessage.response,
                      style: const TextStyle(
                        fontSize: 14,
                        color: AppColors.textPrimary,
                        height: 1.4,
                      ),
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

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inDays < 1) {
      return 'Today at ${DateFormat('HH:mm').format(timestamp)}';
    } else if (difference.inDays < 2) {
      return 'Yesterday at ${DateFormat('HH:mm').format(timestamp)}';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return DateFormat('MMM d, yyyy').format(timestamp);
    }
  }

  Color _getLanguageColor(String language) {
    switch (language.toLowerCase()) {
      case 'vi':
      case 'vietnamese':
        return Colors.green;
      case 'en':
      case 'english':
        return Colors.blue;
      default:
        return AppColors.primary;
    }
  }

  String _getLanguageLabel(String language) {
    switch (language.toLowerCase()) {
      case 'vi':
      case 'vietnamese':
        return 'VI';
      case 'en':
      case 'english':
        return 'EN';
      default:
        return language.toUpperCase();
    }
  }
}

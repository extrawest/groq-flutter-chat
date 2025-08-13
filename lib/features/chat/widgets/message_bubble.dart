import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:groq_chat/features/chat/models/message.dart';
import 'package:groq_chat/core/constants/app_constants.dart';
import 'package:groq_chat/core/theme/app_theme.dart';

class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
  });
  final Message message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isUser = message.type == MessageType.user;

    return Container(
      margin: EdgeInsets.only(
        left: isUser ? 50 : 0,
        right: isUser ? 0 : 50,
        bottom: 8,
      ),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser) ...[
                CircleAvatar(
                  radius: AppConstants.avatarSize / 2,
                  backgroundColor: theme.colorScheme.primary,
                  child: Icon(
                    Icons.smart_toy,
                    color: theme.colorScheme.onPrimary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Container(
                  padding: const EdgeInsets.all(AppConstants.messagePadding),
                  decoration: BoxDecoration(
                    color: _getBubbleColor(isUser, isDark),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(
                          AppConstants.messageBubbleRadius),
                      topRight: const Radius.circular(
                          AppConstants.messageBubbleRadius),
                      bottomLeft: Radius.circular(
                          isUser ? AppConstants.messageBubbleRadius : 4),
                      bottomRight: Radius.circular(
                          isUser ? 4 : AppConstants.messageBubbleRadius),
                    ),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      color: _getTextColor(isUser, isDark),
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
              if (isUser) ...[
                const SizedBox(width: 8),
                CircleAvatar(
                  radius: AppConstants.avatarSize / 2,
                  backgroundColor: theme.colorScheme.secondary,
                  child: Icon(
                    Icons.person,
                    color: theme.colorScheme.onSecondary,
                    size: 20,
                  ),
                ),
              ],
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              left: isUser ? 0 : AppConstants.avatarSize + 8,
              right: isUser ? AppConstants.avatarSize + 8 : 0,
              top: 4,
            ),
            child: Text(
              DateFormat('HH:mm').format(message.timestamp),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getBubbleColor(bool isUser, bool isDark) {
    if (isUser) {
      return isDark ? AppColors.userBubbleDark : AppColors.userBubbleLight;
    } else {
      return isDark ? AppColors.botBubbleDark : AppColors.botBubbleLight;
    }
  }

  Color _getTextColor(bool isUser, bool isDark) {
    if (isUser) {
      return isDark ? AppColors.userTextDark : AppColors.userTextLight;
    } else {
      return isDark ? AppColors.botTextDark : AppColors.botTextLight;
    }
  }
}

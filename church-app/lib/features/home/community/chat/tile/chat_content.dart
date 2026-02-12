import 'package:church_app/features/home/community/chat/tile/unread_badge.dart';
import 'package:flutter/material.dart';

class ChatContent extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final int unreadCount;
  final bool isRead;
  final bool isTyping;

  const ChatContent({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.unreadCount,
    required this.isRead,
    required this.isTyping,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeader(theme),
        const SizedBox(height: 6),
        _buildMessageRow(theme),
      ],
    );
  }

  Widget _buildHeader(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            name,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: unreadCount > 0
                  ? FontWeight.bold
                  : FontWeight.w600,
            ),
          ),
        ),
        Text(
          time,
          style: theme.textTheme.bodySmall?.copyWith(
            color: unreadCount > 0
                ? theme.colorScheme.secondary
                : Colors.grey,
          ),
        ),
      ],
    );
  }

  Widget _buildMessageRow(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: isTyping
              ? Text(
                  "Typing...",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.secondary,
                    fontStyle: FontStyle.italic,
                  ),
                )
              : Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
                ),
        ),
        if (unreadCount > 0) ...[
          const SizedBox(width: 8),
          UnreadBadge(count: unreadCount),
        ],
      ],
    );
  }
}

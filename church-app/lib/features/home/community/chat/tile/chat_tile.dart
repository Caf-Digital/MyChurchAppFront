import 'package:church_app/features/home/community/chat/tile/chat_avatar.dart';
import 'package:church_app/features/home/community/chat/tile/chat_content.dart';
import 'package:flutter/material.dart';

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final int unreadCount;
  final String avatarUrl;
  final bool isRead;
  final bool isTyping;
  final VoidCallback? onTap;

  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.unreadCount,
    required this.avatarUrl,
    this.isRead = true,
    this.isTyping = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
        child: Row(
          children: [
            ChatAvatar(avatarUrl: avatarUrl),
            const SizedBox(width: 14),
            Expanded(
              child: ChatContent(
                name: name,
                message: message,
                time: time,
                unreadCount: unreadCount,
                isRead: isRead,
                isTyping: isTyping,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


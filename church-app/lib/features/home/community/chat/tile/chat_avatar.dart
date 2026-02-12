import 'package:flutter/material.dart';

class ChatAvatar extends StatelessWidget {
  final String avatarUrl;

  const ChatAvatar({super.key, required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 26,
      backgroundImage: AssetImage(avatarUrl),
    );
  }
}
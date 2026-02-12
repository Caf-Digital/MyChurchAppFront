import 'package:church_app/features/home/community/chat/chat_discussion_page.dart';
import 'package:church_app/features/home/community/chat/tile/chat_tile.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';


class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key});

  @override
  Widget build(BuildContext context) {
    final List <Map> messages = [
      {
        "name" : "Erica",
        "message" : "Test Message",
        "time" : "12:00",
        "isRead" : true,
        "unreadCount" : 0,
      },
      {
        "name" : "John",
        "message" : "Message undread yet",
        "time" : "15/01/2026",
        "isRead" : false,
        "unreadCount" : 55,
      },
      {
        "name" : "Bob",
        "message" : "huhuhuuhhu",
        "time" : "11/01/2026",
        "isRead" : true,
        "unreadCount" : 0,
      },
      {
        "name" : "Jean",
        "message" : "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
        "time" : "10/01/2026",
        "isRead" : true,
        "unreadCount" : 1,
        "" : "",
      },
    ];
    return ListView.separated(
      itemCount: messages.length,
      itemBuilder: (context, index) => ChatTile(
        name: messages[index]["name"],
        message: messages[index]["message"],
        time: messages[index]["time"],
        isRead: messages[index]["isRead"],
        unreadCount: messages[index]["unreadCount"],
        avatarUrl: "assets/images/static_imgs/avatar/avatar_7.jpg",
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ChatDiscussionPage()));
        },
      ),
      separatorBuilder: (_, _) => const Gap(16),
    );
  }
}
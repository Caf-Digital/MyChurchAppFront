import 'package:church_app/core/widgets/inputs/search_field.dart';
import 'package:church_app/features/home/community/chat/bubble/chat_bubble.dart';
import 'package:church_app/features/home/community/chat/bubble/chat_categorie_menu.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){FocusScope.of(context).unfocus();},
      child: Scaffold(
        appBar: AppBar(title: Text("Chat"), elevation: 0,),
        body: Container(
          padding: EdgeInsets.fromLTRB(20,16,20,0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SearchField(controller: controller, hint: "Recercher un message...",),
              Gap(16),
              ChatCategoryMenu(),
              Gap(16),
              Expanded(child: ChatBubble()),
            ],
          ),
        ),
      ),
    );
  }
}
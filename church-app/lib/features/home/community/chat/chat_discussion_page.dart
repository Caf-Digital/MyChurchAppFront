import 'package:church_app/core/constants/colors.dart';
import 'package:church_app/models/message.dart';
import 'package:flutter/material.dart';
import 'package:iconify_design/iconify_design.dart';

class ChatDiscussionPage extends StatefulWidget {
  const ChatDiscussionPage({super.key});

  @override
  State<ChatDiscussionPage> createState() => _ChatDiscussionPageState();
}

class _ChatDiscussionPageState extends State<ChatDiscussionPage> {
  final List<Message> messages = [];
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final ColorScheme theme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Discussion"),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              // Gérer les options ici
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(value)));
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: "Option 1", child: Text("Option 1")),
              const PopupMenuItem(value: "Option 2", child: Text("Option 2")),
              const PopupMenuItem(value: "Option 3", child: Text("Option 3")),
            ],
          )
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              reverse: true,
              itemBuilder: (context, index) {
                final msg = messages[messages.length - 1 - index];
                return _buildMessageBubble(msg);
              },
            ),
          ),
          const Divider(height: 1),
          _buildInputArea(theme),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Message msg) {
    return Align(
      alignment: msg.isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: msg.isMe ? AppColors.messageBackgroundMe : AppColors.messageBackgroundNotMe,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(12), 
            topRight: Radius.circular(12), 
            bottomLeft: Radius.circular(msg.isMe ? 12 : 0), 
            bottomRight: Radius.circular(msg.isMe ? 0 : 12)
          ),
        ),
        child: Text(
          msg.text,
          style: TextStyle(color: msg.isMe ? Colors.white : Colors.black87),
        ),
      ),
    );
  }

  Widget _buildInputArea(ColorScheme theme) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      child: Row(
        children: [
          _inputMessage(),
          const SizedBox(width: 8),
          _sendMessage(),
          IconButton(
            icon: const Icon(Icons.send),
            onPressed: () {
              if (_controller.text.trim().isEmpty) return;
              setState(() {
                messages.add(Message(text: _controller.text.trim(), isMe: true, sender: "John Doe", dateTime: DateTime.now()));
                _controller.clear();
              });
            },
          )
        ],
      ),
    );
  }

  IconButton _sendMessage() {
    return IconButton(
          icon: const IconifyIcon(
            icon :"icon: iconamoon:send",
            size: 28,
          ),
          onPressed: () {
            // Action du bouton link
            ScaffoldMessenger.of(context)
                .showSnackBar(const SnackBar(content: Text("Link clicked")));
          },
        );
  }

  Expanded _inputMessage() {
    return Expanded(
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              hintText: "Écrire un message...",
              border: OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(25)),
                borderSide: BorderSide.none,
              ),
              filled: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16, vertical: 0),
            ),
          ),
        );
  }
}
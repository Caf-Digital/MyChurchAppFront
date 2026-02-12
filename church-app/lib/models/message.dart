class Message {
    final String text;
    final String sender;
    final DateTime dateTime;
    final bool isMe;

    Message({required this.text, required this.sender, required this.dateTime , this.isMe = false});
}
enum MessageSender {
  user,
  bot,
}

class ChatMessage {
  final String id;
  final String text;
  final MessageSender sender;
  final bool isTyping;
  final DateTime timestamp;

  const ChatMessage({
    required this.id,
    required this.text,
    required this.sender,
    this.isTyping = false,
    required this.timestamp,
  });

  ChatMessage copyWith({
    String? id,
    String? text,
    MessageSender? sender,
    bool? isTyping,
    DateTime? timestamp,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      sender: sender ?? this.sender,
      isTyping: isTyping ?? this.isTyping,
      timestamp: timestamp ?? this.timestamp,
    );
  }
}

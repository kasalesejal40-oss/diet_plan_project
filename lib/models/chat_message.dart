class ChatMessage {
  final String role; // "user" or "model"
  final String text;

  ChatMessage({required this.role, required this.text});

  Map<String, dynamic> toJson() => {
        "role": role,
        "text": text,
      };

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    return ChatMessage(
      role: json["role"],
      text: json["text"],
    );
  }
}

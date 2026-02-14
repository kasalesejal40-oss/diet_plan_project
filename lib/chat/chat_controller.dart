/*import 'package:flutter/material.dart';
import 'package:sezz/services/diet_chat_service.dart';

class ChatController extends ChangeNotifier {
  final DietChatService _service = DietChatService();
  final List<Map<String, String>> messages = [];

  Future<void> send(String text) async {
    messages.add({'role': 'user', 'text': text});
    notifyListeners();

    final reply = await _service.sendMessage(text);

    messages.add({'role': 'bot', 'text': reply});
    notifyListeners();
  }
}*/

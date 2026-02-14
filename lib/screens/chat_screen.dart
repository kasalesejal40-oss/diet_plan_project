import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/ai_service.dart';
import '../chat/chat_message.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final AIService _aiService = AIService();

  final List<ChatMessage> _messages = [];
  bool _isTyping = false;

  String get userId => FirebaseAuth.instance.currentUser?.uid ?? "guest_user";

  @override
  void initState() {
    super.initState();
    _loadChatHistory();
  }

  /// 🔥 Load old chats
  Future<void> _loadChatHistory() async {
    final snapshot = await FirebaseFirestore.instance
        .collection("users")
        .doc(userId)
        .collection("diet_chats")
        .orderBy("timestamp")
        .get();

    setState(() {
      _messages.clear();
      _messages.addAll(
        snapshot.docs.map((d) => ChatMessage.fromMap(d.data())),
      );
    });

    _scrollToBottom();
  }

  Future<void> _saveMessage(ChatMessage msg) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(userId)
        .collection("diet_chats")
        .add(msg.toMap());
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _handleSend() async {
    if (_textController.text.trim().isEmpty) return;

    final userMsg = ChatMessage(
      role: "user",
      text: _textController.text.trim(),
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMsg);
      _isTyping = true;
    });

    _textController.clear();
    _scrollToBottom();
    await _saveMessage(userMsg);

    final aiReply = await _aiService.getDietResponse(_messages);

    if (!mounted) return;

    final botMsg = ChatMessage(
      role: "model",
      text: aiReply,
      timestamp: DateTime.now(),
    );

    await _saveMessage(botMsg);

    setState(() {
      _messages.add(botMsg);
      _isTyping = false;
    });

    _scrollToBottom();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Diet Chatbot"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE0F2F1),
              Color(0xFFB2DFDB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Card(
            margin: const EdgeInsets.all(16),
            elevation: 14,
            shadowColor: Colors.black26,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: [
                const SizedBox(height: 12),

                /// CHAT AREA
                Expanded(
                  child: _messages.isEmpty
                      ? const Center(
                          child: Text(
                            "Ask me anything about diet 🍎",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          controller: _scrollController,
                          padding: const EdgeInsets.all(16),
                          itemCount: _messages.length,
                          itemBuilder: (context, index) {
                            final msg = _messages[index];
                            final isUser = msg.role == "user";
                            return _buildBubble(msg.text, isUser);
                          },
                        ),
                ),

                if (_isTyping)
                  const Padding(
                    padding: EdgeInsets.all(8),
                    child: Text(
                      "AI is typing...",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),

                _buildInput(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// CHAT BUBBLE
  Widget _buildBubble(String text, bool isUser) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFF00695C) : const Color(0xFFE0F2F1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: MarkdownBody(
          data: text,
          styleSheet: MarkdownStyleSheet(
            p: TextStyle(
              color: isUser ? Colors.white : Colors.black87,
              fontSize: 15,
            ),
          ),
        ),
      ),
    );
  }

  /// INPUT FIELD (LOGIN STYLE)
  Widget _buildInput() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: const Color(0xFFE0F2F1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                controller: _textController,
                decoration: const InputDecoration(
                  hintText: "Ask a diet question...",
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 24,
            backgroundColor: const Color(0xFF00695C),
            child: IconButton(
              icon: const Icon(Icons.send, color: Colors.white),
              onPressed: _handleSend,
            ),
          ),
        ],
      ),
    );
  }
}

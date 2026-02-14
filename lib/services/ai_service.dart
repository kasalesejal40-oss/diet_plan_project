//static const String _apiKey = "AIzaSyAIxgk-yEWNdA6Nl0rRK8w99Ui0HgHk2t8";
/*import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class AIService {
  static const String _apiKey = "AIzaSyAIxgk-yEWNdA6Nl0rRK8w99Ui0HgHk2t8";

  final GenerativeModel _model;

  AIService()
      : _model = GenerativeModel(
          // UPDATED: Matches your terminal output
          model: 'gemini-2.5-flash',
          apiKey: _apiKey,
        );

  Future<String> getDietResponse(String prompt) async {
    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);

      return response.text ?? "I couldn't generate that information.";
    } catch (e) {
      print("AI Error: $e");
      return "Something went wrong. Please try again.";
    }
  }
}
*/
import 'package:google_generative_ai/google_generative_ai.dart';
import '../chat/chat_message.dart';

class AIService {
  static const String _apiKey = "AIzaSyAIxgk-yEWNdA6Nl0rRK8w99Ui0HgHk2t8";

  final GenerativeModel _model = GenerativeModel(
    model: 'gemini-2.5-flash',
    apiKey: _apiKey,
  );

  /// ChatGPT-style response with memory
  Future<String> getDietResponse(List<ChatMessage> history) async {
    try {
      final contents = history.map((msg) {
        return Content.text("${msg.role}: ${msg.text}");
      }).toList();

      final response = await _model.generateContent(contents);

      return response.text ?? "I couldn't generate a response.";
    } catch (e) {
      return "Something went wrong. Please try again.";
    }
  }
}

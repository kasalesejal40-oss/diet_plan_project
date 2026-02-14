import 'dart:convert';
import 'package:http/http.dart' as http;

class DietChatService {
  //static const String _baseUrl = 'http://localhost:5000';
  static const String _baseUrl = 'http://10.0.2.2:5000';

  Future<String> sendMessage(String message) async {
    try {
      final response = await http.post(
        Uri.parse("http://10.0.2.2:5000/chat"), // emulator
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "message": message,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data["reply"] ?? "No reply";
      } else {
        return "Error ${response.statusCode}";
      }
    } catch (e) {
      return "Server not responding";
    }
  }
}

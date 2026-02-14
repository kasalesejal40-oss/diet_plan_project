import 'dart:convert';
import 'package:http/http.dart' as http;

class DietService {
  static const String apiUrl = "http://127.0.0.1:5000/predict";
  // Browser + same PC

  static Future<Map<String, dynamic>> getDietPlan({
    required double bmi,
    required String disease,
    required String preference,
    required String goal,
  }) async {
    final response = await http.post(
      Uri.parse(apiUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "bmi": bmi,
        "disease": disease,
        "preference": preference,
        "goal": goal,
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to load diet plan");
    }
  }
}

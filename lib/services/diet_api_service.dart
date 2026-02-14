import 'dart:convert';
import 'package:http/http.dart' as http;

class DietApiService {
  // CHOOSE ONE based on your device:

  // For Android Emulator:
  //static const String apiUrl = 'http://10.135.14.157:5000';

  // For Physical Android Phone (use your PC's IP):
  static const String baseUrl = 'http://10.135.14.157:5000';

  Future<Map<String, dynamic>> getRecommendations({
    required double weight,
    required double height,
    required String dietGoal,
    required String gender,
    required String dietType,
    List<String>? diseases,
  }) async {
    try {
      print('🔄 Attempting to connect to: $baseUrl/recommend');

      final response = await http
          .post(
        Uri.parse('$baseUrl/recommend'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'weight': weight,
          'height': height,
          'diet_goal': dietGoal,
          'gender': gender,
          'diet_type': dietType,
          'diseases': diseases ?? [],
        }),
      )
          .timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Connection timeout - API server may not be running');
        },
      );

      print('📥 Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Connection error: $e');
      rethrow;
    }
  }

  Future<bool> checkHealth() async {
    try {
      print('🏥 Health check: $baseUrl/health');

      final response = await http
          .get(
            Uri.parse('$baseUrl/health'),
          )
          .timeout(const Duration(seconds: 10));

      print('✅ Health check response: ${response.statusCode}');
      return response.statusCode == 200;
    } catch (e) {
      print('❌ Health check failed: $e');
      return false;
    }
  }
}
/*
import 'dart:convert';
import 'package:http/http.dart' as http;

class DietApiService {
  // CHOOSE ONE based on your device:
//static const String apiUrl = 'http://10.135.14.157:5000';

  // For Android Emulator:
  static const String baseUrl = 'http://10.0.2.2:5000';

  // For Physical Android Phone (use your PC's IP):
  // static const String baseUrl = 'http://10.135.14.157:5000';

  Future<Map<String, dynamic>> getRecommendations({
    required double weight,
    required double height,
    required String dietGoal,
    required String gender,
    required String dietType,
    List<String>? diseases,
  }) async {
    try {
      print('🔄 Attempting to connect to: $baseUrl/recommend');

      final response = await http
          .post(
        Uri.parse('$baseUrl/recommend'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'weight': weight,
          'height': height,
          'diet_goal': dietGoal,
          'gender': gender,
          'diet_type': dietType,
          'diseases': diseases ?? [],
        }),
      )
          .timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          throw Exception('Connection timeout - API server may not be running');
        },
      );

      print('📥 Response status: ${response.statusCode}');

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Connection error: $e');
      rethrow;
    }
  }

  Future<bool> checkHealth() async {
    try {
      print('🏥 Health check: $baseUrl/health');

      final response = await http
          .get(
            Uri.parse('$baseUrl/health'),
          )
          .timeout(const Duration(seconds: 10));

      print('✅ Health check response: ${response.statusCode}');
      return response.statusCode == 200;
    } catch (e) {
      print('❌ Health check failed: $e');
      return false;
    }
  }
}
*/
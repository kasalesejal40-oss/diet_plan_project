import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/nutrition_model.dart';

class NutritionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Map<String, dynamic>> getNutritionByGoal(String goal) async {
    /// Normalize goal
    String normalizedGoal = goal.toLowerCase();

    String docId;

    switch (normalizedGoal) {
      case 'lose':
      case 'loss':
        docId = 'weight_loss';
        break;

      case 'gain':
        docId = 'weight_gain';
        break;

      case 'maintain':
        docId = 'weight_maintain';
        break;

      default:
        docId = 'weight_maintain';
    }

    final doc = await _firestore.collection('nutrition_plans').doc(docId).get();

    if (!doc.exists) {
      throw Exception("Nutrition data not found for $docId");
    }

    final data = doc.data() ?? {};

    /// Safe parsing
    List<NutritionItem> fruits = [];
    List<NutritionItem> dryFruits = [];
    WaterModel? water;

    if (data['fruits'] != null) {
      fruits = (data['fruits'] as List)
          .map((e) => NutritionItem.fromMap(e as Map<String, dynamic>))
          .toList();
    }

    if (data['dryFruits'] != null) {
      dryFruits = (data['dryFruits'] as List)
          .map((e) => NutritionItem.fromMap(e as Map<String, dynamic>))
          .toList();
    }

    if (data['water'] != null) {
      water = WaterModel.fromMap(data['water']);
    }

    return {
      'fruits': fruits,
      'dryFruits': dryFruits,
      'water': water,
    };
  }
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/goal_nutrition_dataset.dart';

class NutritionRecommendationService {
  static Future<void> generateAndSaveRecommendation(String goal) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final data = GoalNutritionDataset.getData(goal);

    await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .collection("recommendations")
        .add({
      "goal": goal,
      "fruits": data["fruits"],
      "dryFruits": data["dryFruits"],
      "water": data["water"],
      "createdAt": Timestamp.now(),
    });
  }
}

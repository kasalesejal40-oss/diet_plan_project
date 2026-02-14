import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';

class GoalPlanService {
  Future<void> generateAndStorePlan(UserProfile profile) async {
    final uid = profile.uid;

    final weight = profile.weight;
    final height = profile.height / 100;
    final bmi = weight / (height * height);

    List<Map<String, dynamic>> items = [];

    if (profile.goal == "Lose") {
      items = [
        {
          "type": "fruit",
          "name": bmi > 25 ? "Papaya" : "Apple",
          "quantity": "1 bowl",
          "time": "8:00 AM"
        },
        {
          "type": "dry_fruit",
          "name": "5 Almonds",
          "quantity": "Soaked",
          "time": "7:00 AM"
        },
        {
          "type": "water",
          "name": "Warm Lemon Water",
          "quantity": "${(weight * 0.035).toStringAsFixed(1)} L daily",
          "time": "Throughout Day"
        },
      ];
    } else if (profile.goal == "Gain") {
      items = [
        {
          "type": "fruit",
          "name": "Banana",
          "quantity": "2 pieces",
          "time": "After Workout"
        },
        {
          "type": "dry_fruit",
          "name": "Almond + Cashew Mix",
          "quantity": "10 pieces",
          "time": "Evening"
        },
        {
          "type": "water",
          "name": "Normal Water",
          "quantity": "${(weight * 0.030).toStringAsFixed(1)} L daily",
          "time": "Throughout Day"
        },
      ];
    } else {
      items = [
        {
          "type": "fruit",
          "name": "Seasonal Fruit",
          "quantity": "1 bowl",
          "time": "Morning"
        },
        {
          "type": "dry_fruit",
          "name": "5 Almonds",
          "quantity": "",
          "time": "Morning"
        },
        {
          "type": "water",
          "name": "Water",
          "quantity": "${(weight * 0.033).toStringAsFixed(1)} L daily",
          "time": "Throughout Day"
        },
      ];
    }

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('daily_plan')
        .doc('today')
        .set({
      "goal": profile.goal,
      "bmi": bmi,
      "items": items,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }
}

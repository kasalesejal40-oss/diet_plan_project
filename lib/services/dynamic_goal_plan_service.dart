import 'package:cloud_firestore/cloud_firestore.dart';

class DynamicGoalPlanService {
  Future<void> generateTodayPlan(String uid) async {
    final userDoc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (!userDoc.exists) return;

    final data = userDoc.data()!;
    final weight = (data['weight'] as num).toDouble();
    final height = (data['height'] as num).toDouble() / 100;
    final goal = data['goal'];
    final dietType = data['dietType'];
    final diseases = List<String>.from(data['diseases'] ?? []);

    final bmi = weight / (height * height);

    List<Map<String, dynamic>> items = [];

    /// WATER CALCULATION
    final waterAmount = (weight * 0.033).toStringAsFixed(1);

    /// GOAL BASED LOGIC
    if (goal == "Lose") {
      items.add({
        "type": "fruit",
        "name": bmi > 25 ? "Papaya" : "Apple",
        "quantity": "1 bowl",
        "time": "8:00 AM"
      });

      items.add({
        "type": "dry_fruit",
        "name": "5 Soaked Almonds",
        "quantity": "",
        "time": "7:00 AM"
      });
    } else if (goal == "Gain") {
      items.add({
        "type": "fruit",
        "name": "Banana",
        "quantity": "2 pieces",
        "time": "After Workout"
      });

      items.add({
        "type": "dry_fruit",
        "name": "Almond + Cashew Mix",
        "quantity": "10 pieces",
        "time": "Evening"
      });
    } else {
      items.add({
        "type": "fruit",
        "name": "Seasonal Fruit",
        "quantity": "1 bowl",
        "time": "Morning"
      });

      items.add({
        "type": "dry_fruit",
        "name": "5 Almonds",
        "quantity": "",
        "time": "Morning"
      });
    }

    /// DISEASE CUSTOMIZATION
    if (diseases.contains("Diabetes")) {
      items.removeWhere((item) => item['name'] == "Banana");
    }

    /// WATER (for all)
    items.add({
      "type": "water",
      "name": "Water",
      "quantity": "$waterAmount L daily",
      "time": "Throughout Day"
    });

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('daily_plan')
        .doc('today')
        .set({
      "goal": goal,
      "bmi": bmi,
      "dietType": dietType,
      "items": items,
      "timestamp": FieldValue.serverTimestamp(),
    });
  }
}

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DailyNutritionPage extends StatefulWidget {
  const DailyNutritionPage({super.key});

  @override
  State<DailyNutritionPage> createState() => _DailyNutritionPageState();
}

class _DailyNutritionPageState extends State<DailyNutritionPage> {
  final uid = FirebaseAuth.instance.currentUser!.uid;

  String goal = '';
  String fruits = '';
  String dryFruits = '';
  String water = '';
  String timing = '';

  @override
  void initState() {
    super.initState();
    _loadUserGoal();
  }

  // 🔥 Load goal from Firestore
  Future<void> _loadUserGoal() async {
    final doc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    goal = doc.data()?['goal'] ?? 'Maintain';

    _generatePlan();
    _saveToFirestore();
  }

  // 🔥 Generate recommendation
  void _generatePlan() {
    if (goal == 'Lose') {
      fruits = "Apple, Papaya, Guava";
      dryFruits = "5 Almonds + 2 Walnuts";
      water = "3 - 3.5 Liters";
      timing =
          "Morning: Warm water\nMid-morning: Fruit\nEvening: Dry fruits\nBefore bed: Warm water";
    } else if (goal == 'Gain') {
      fruits = "Banana, Mango, Chikoo";
      dryFruits = "10 Almonds + 5 Cashews + 2 Dates";
      water = "2.5 - 3 Liters";
      timing =
          "Morning: Banana shake\nMid-morning: Fruit\nEvening: Dry fruits\nNight: Milk + Dates";
    } else {
      fruits = "Apple, Banana, Orange";
      dryFruits = "5 Almonds + 2 Dates";
      water = "2.5 - 3 Liters";
      timing = "Morning: Warm water\nMid-morning: Fruit\nEvening: Dry fruits";
    }
  }

  // 🔥 Auto save
  Future<void> _saveToFirestore() async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('daily_nutrition')
        .add({
      'goal': goal,
      'fruits': fruits,
      'dryFruits': dryFruits,
      'water': water,
      'timing': timing,
      'createdAt': DateTime.now(),
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daily Nutrition Plan"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),

      // 🔥 LOGIN STYLE GRADIENT
      body: Container(
        width: double.infinity,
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              _buildCard("🎯 Goal", goal),
              _buildCard("🍎 Fruits", fruits),
              _buildCard("🥜 Dry Fruits", dryFruits),
              _buildCard("💧 Water Intake", water),
              _buildCard("⏰ Timing", timing),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard(String title, String value) {
    return Card(
      elevation: 10,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF00695C))),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }
}

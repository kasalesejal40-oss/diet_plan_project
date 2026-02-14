import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'nutrition_suggestion_page.dart';

class OpenNutritionPage extends StatefulWidget {
  const OpenNutritionPage({super.key});

  @override
  State<OpenNutritionPage> createState() => _OpenNutritionPageState();
}

class _OpenNutritionPageState extends State<OpenNutritionPage> {
  String? goal;

  @override
  void initState() {
    super.initState();
    loadGoal();
  }

  Future<void> loadGoal() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    final doc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    setState(() {
      goal = doc['goal'];
    });
  }

  @override
  Widget build(BuildContext context) {
    if (goal == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return NutritionSuggestionPage(goal: goal!);
  }
}

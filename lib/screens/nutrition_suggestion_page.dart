import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/nutrition_recommendation_service.dart';

class NutritionSuggestionPage extends StatefulWidget {
  const NutritionSuggestionPage({super.key});

  @override
  State<NutritionSuggestionPage> createState() =>
      _NutritionSuggestionPageState();
}

class _NutritionSuggestionPageState extends State<NutritionSuggestionPage> {
  String userGoal = "Maintain";

  @override
  void initState() {
    super.initState();
    loadGoal();
  }

  Future<void> loadGoal() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(user.uid)
        .get();

    final data = doc.data();
    if (data != null && data["goal"] != null) {
      setState(() {
        userGoal = data["goal"];
      });

      await NutritionRecommendationService.generateAndSaveRecommendation(
          userGoal);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Nutrition Suggestions",
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: FirebaseFirestore.instance
                        .collection("users")
                        .doc(user!.uid)
                        .collection("recommendations")
                        .orderBy("createdAt", descending: true)
                        .limit(1)
                        .snapshots(),
                    builder: (context, snapshot) {
                      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                        return const Center(
                            child:
                                CircularProgressIndicator(color: Colors.white));
                      }

                      final data = snapshot.data!.docs.first.data()
                          as Map<String, dynamic>;

                      return Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: ListView(
                          children: [
                            Text("Goal: ${data["goal"]}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold)),
                            const SizedBox(height: 15),
                            const Text("Fruits",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            ...List.generate(data["fruits"].length, (index) {
                              final item = data["fruits"][index];
                              return ListTile(
                                title: Text(item["name"]),
                                subtitle: Text(
                                    "${item["quantity"]} • ${item["time"]}"),
                              );
                            }),
                            const SizedBox(height: 10),
                            const Text("Dry Fruits",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            ...List.generate(data["dryFruits"].length, (index) {
                              final item = data["dryFruits"][index];
                              return ListTile(
                                title: Text(item["name"]),
                                subtitle: Text(
                                    "${item["quantity"]} • ${item["time"]}"),
                              );
                            }),
                            const SizedBox(height: 10),
                            const Text("Water Intake",
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            ListTile(
                              title: Text(data["water"]["quantity"]),
                              subtitle: Text(data["water"]["schedule"]),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

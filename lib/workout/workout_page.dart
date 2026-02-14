/*import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'workout_service.dart';
import 'workout_plan_provider.dart';

class WorkoutPage extends StatefulWidget {
  const WorkoutPage({super.key});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  final WorkoutService _service = WorkoutService();
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  String userGoal = "maintain";
  Map<String, String> workoutPlan = {};

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadUserGoal();
  }

  Future<void> loadUserGoal() async {
    try {
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (!doc.exists) return;

      userGoal = doc.data()?['goal'] ?? "maintain";

      workoutPlan = WorkoutPlanProvider.getPlan(userGoal);

      await _service.initializeWeek(uid, userGoal);

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading goal: $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  Widget achievementBadge(String label, bool unlocked) {
    return Chip(
      label: Text(label),
      backgroundColor: unlocked ? Colors.green : Colors.grey.shade300,
      labelStyle: TextStyle(
        color: unlocked ? Colors.white : Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Workout Plan (${userGoal.toUpperCase()})"),
        backgroundColor: const Color(0xFF00695C),
      ),
      body: StreamBuilder<Map<String, bool>>(
        stream: _service.weeklyStatus(uid),
        builder: (context, snapshot) {
          final status = snapshot.data ?? {};

          int completed = status.values.where((v) => v).length;

          double progress = status.isEmpty ? 0 : (completed / 7) * 100;

          return Column(
            children: [
              /// 🔥 PROGRESS SECTION
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    LinearProgressIndicator(
                      value: progress / 100,
                      minHeight: 10,
                      backgroundColor: Colors.grey.shade300,
                      color: Colors.green,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      "${progress.toStringAsFixed(0)}% Completed",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 20),

                    /// 🏆 ACHIEVEMENTS
                    Wrap(
                      spacing: 15,
                      children: [
                        achievementBadge("3 Days", completed >= 3),
                        achievementBadge("5 Days", completed >= 5),
                        achievementBadge("Perfect Week", completed == 7),
                      ],
                    ),
                  ],
                ),
              ),

              /// 📅 WORKOUT LIST
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: workoutPlan.keys.map((day) {
                    final done = status[day] == true;

                    return Card(
                      elevation: 3,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(
                          day,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(workoutPlan[day] ?? ""),
                        trailing: done
                            ? const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 30,
                              )
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00695C),
                                ),
                                onPressed: () =>
                                    _service.completeWorkout(uid, day),
                                child: const Text("Complete"),
                              ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fl_chart/fl_chart.dart';
import 'workout_service.dart';
import 'workout_plan_provider.dart';

class WorkoutPage extends StatefulWidget {
  const WorkoutPage({super.key});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  final String uid = FirebaseAuth.instance.currentUser!.uid;
  final WorkoutService _service = WorkoutService();

  String userGoal = "maintain";
  Map<String, String> workoutPlan = {};
  List<double> weightHistory = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final doc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    userGoal = doc.data()?['goal'] ?? "maintain";

    workoutPlan = WorkoutPlanProvider.getPlan(userGoal);

    await _service.initializeWeek(uid, userGoal);

    loadWeightHistory();

    setState(() => isLoading = false);
  }

  Future<void> loadWeightHistory() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('weight_history')
        .orderBy('date')
        .get();

    weightHistory =
        snapshot.docs.map((e) => (e['weight'] as num).toDouble()).toList();
  }

  Future<void> addWeight(double weight) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('weight_history')
        .add({
      'weight': weight,
      'date': Timestamp.now(),
    });

    loadWeightHistory();
  }

  void showAddWeightDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Weight"),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            hintText: "Enter weight (kg)",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () async {
              final weight = double.tryParse(controller.text);
              if (weight != null) {
                await addWeight(weight);
                setState(() {});
              }
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      ),
    );
  }

  Widget buildWeightGraph() {
    if (weightHistory.isEmpty) {
      return const Center(child: Text("No weight data yet"));
    }

    return SizedBox(
      height: 200,
      child: LineChart(
        LineChartData(
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),
          titlesData: FlTitlesData(show: false),
          lineBarsData: [
            LineChartBarData(
              spots: List.generate(
                weightHistory.length,
                (i) => FlSpot(i.toDouble(), weightHistory[i]),
              ),
              isCurved: true,
              dotData: FlDotData(show: true),
              belowBarData: BarAreaData(show: false),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Workout Progress"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),
      body: Container(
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
        child: StreamBuilder<Map<String, bool>>(
          stream: _service.weeklyStatus(uid),
          builder: (context, snapshot) {
            final status = snapshot.data ?? {};
            int completed = status.values.where((v) => v).length;
            double progress = status.isEmpty ? 0 : completed / 7;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  /// CARD CONTAINER
                  Card(
                    elevation: 14,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22)),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          const Text(
                            "Weekly Progress",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          LinearProgressIndicator(
                            value: progress,
                            minHeight: 10,
                            backgroundColor: Colors.grey.shade300,
                            color: const Color(0xFF00695C),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${(progress * 100).toStringAsFixed(0)}% Completed",
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 20),

                          /// ACHIEVEMENTS
                          Wrap(
                            spacing: 10,
                            children: [
                              _badge("3 Days", completed >= 3),
                              _badge("5 Days", completed >= 5),
                              _badge("Perfect Week", completed == 7),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// WEIGHT GRAPH CARD
                  Card(
                    elevation: 14,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22)),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          const Text(
                            "Weight Progress",
                            style: TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 15),
                          buildWeightGraph(),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF00695C),
                            ),
                            onPressed: showAddWeightDialog,
                            child: const Text(
                              "Add Weight",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// WORKOUT LIST
                  ...workoutPlan.keys.map((day) {
                    final done = status[day] == true;

                    return Card(
                      child: ListTile(
                        title: Text(day),
                        subtitle: Text(workoutPlan[day] ?? ""),
                        trailing: done
                            ? const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              )
                            : ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF00695C),
                                ),
                                onPressed: () =>
                                    _service.completeWorkout(uid, day),
                                child: const Text(
                                  "Complete",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                      ),
                    );
                  }).toList(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _badge(String text, bool unlocked) {
    return Chip(
      label: Text(text),
      backgroundColor:
          unlocked ? const Color(0xFF00695C) : Colors.grey.shade300,
      labelStyle: TextStyle(
        color: unlocked ? Colors.white : Colors.black,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

/*import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/workout_service.dart';
import 'workout_progress_chart.dart';
import 'workout_achievements.dart';

class WorkoutPage extends StatefulWidget {
  const WorkoutPage({super.key});

  @override
  State<WorkoutPage> createState() => _WorkoutPageState();
}

class _WorkoutPageState extends State<WorkoutPage> {
  final uid = FirebaseAuth.instance.currentUser!.uid;
  final WorkoutService _service = WorkoutService();

  final days = const [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text(
          'Weekly Workout Progress',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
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
            final completed = status.values.where((v) => v).length;

            return SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Card(
                  elevation: 14,
                  shadowColor: Colors.black26,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// 🔥 TOP ICON + TITLE
                        const Center(
                          child: Column(
                            children: [
                              Icon(
                                Icons.fitness_center,
                                size: 48,
                                color: Color(0xFF00695C),
                              ),
                              SizedBox(height: 12),
                              Text(
                                "Your Weekly Workout",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        /// 📊 PROGRESS CHART
                        WorkoutProgressChart(uid: uid),

                        const SizedBox(height: 25),

                        /// 🏆 ACHIEVEMENTS
                        const Text(
                          'Achievements',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),

                        Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            AchievementBadge(
                              icon: Icons.star,
                              label: 'First Day',
                              unlocked: completed >= 1,
                            ),
                            AchievementBadge(
                              icon: Icons.local_fire_department,
                              label: '3 Days',
                              unlocked: completed >= 3,
                            ),
                            AchievementBadge(
                              icon: Icons.flash_on,
                              label: '5 Days',
                              unlocked: completed >= 5,
                            ),
                            AchievementBadge(
                              icon: Icons.emoji_events,
                              label: 'Perfect Week',
                              unlocked: completed == 7,
                            ),
                          ],
                        ),

                        const SizedBox(height: 25),

                        const Divider(),

                        const SizedBox(height: 10),

                        /// 📅 DAILY LIST
                        const Text(
                          'Weekly Plan',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: days.length,
                          itemBuilder: (context, index) {
                            final day = days[index];
                            final done = status[day] == true;

                            return Container(
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE0F2F1),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    day,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  done
                                      ? const Icon(
                                          Icons.check_circle,
                                          color: Colors.green,
                                        )
                                      : ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFF00695C),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          onPressed: () async {
                                            await _service.completeWorkout(
                                                uid, day);
                                          },
                                          child: const Text(
                                            'Complete',
                                            style:
                                                TextStyle(color: Colors.white),
                                          ),
                                        ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
*/
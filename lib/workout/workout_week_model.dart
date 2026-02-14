import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutWeek {
  final String weekId;
  final String goal;
  final Map<String, bool> completedDays;
  final int totalCompleted;

  WorkoutWeek({
    required this.weekId,
    required this.goal,
    required this.completedDays,
    required this.totalCompleted,
  });

  factory WorkoutWeek.fromMap(Map<String, dynamic> map) {
    return WorkoutWeek(
      weekId: map['weekId'],
      goal: map['goal'],
      completedDays: Map<String, bool>.from(map['completedDays'] ?? {}),
      totalCompleted: map['totalCompleted'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'weekId': weekId,
      'goal': goal,
      'completedDays': completedDays,
      'totalCompleted': totalCompleted,
      'createdAt': Timestamp.now(),
    };
  }
}

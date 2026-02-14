import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String getCurrentWeekId() {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    return "${startOfWeek.year}-${startOfWeek.month}-${startOfWeek.day}";
  }

  Future<void> initializeWeek(String uid, String goal) async {
    final weekId = getCurrentWeekId();
    final weekRef = _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .doc(weekId);

    final snapshot = await weekRef.get();

    if (!snapshot.exists) {
      await weekRef.set({
        "goal": goal,
        "weekStart": Timestamp.now(),
        "completedDays": 0,
        "progressPercent": 0,
        "status": {
          "Monday": false,
          "Tuesday": false,
          "Wednesday": false,
          "Thursday": false,
          "Friday": false,
          "Saturday": false,
          "Sunday": false,
        }
      });
    }
  }

  Stream<Map<String, bool>> weeklyStatus(String uid) {
    final weekId = getCurrentWeekId();

    return _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .doc(weekId)
        .snapshots()
        .map((doc) {
      if (!doc.exists) return {};
      return Map<String, bool>.from(doc['status']);
    });
  }

  Future<void> completeWorkout(String uid, String day) async {
    final weekId = getCurrentWeekId();
    final weekRef = _firestore
        .collection('users')
        .doc(uid)
        .collection('workouts')
        .doc(weekId);

    final doc = await weekRef.get();
    if (!doc.exists) return;

    Map<String, bool> status = Map<String, bool>.from(doc['status']);

    if (status[day] == true) return;

    status[day] = true;

    int completed = status.values.where((v) => v).length;

    double percent = (completed / 7) * 100;

    await weekRef.update({
      "status": status,
      "completedDays": completed,
      "progressPercent": percent,
    });

    // 🎯 If week complete → store history
    if (completed == 7) {
      await saveHistory(uid, completed, percent);
    }
  }

  Future<void> saveHistory(String uid, int completed, double percent) async {
    final weekId = getCurrentWeekId();

    final userDoc = await _firestore.collection('users').doc(uid).get();

    double weight = (userDoc['weight'] ?? 0).toDouble();

    await _firestore
        .collection('users')
        .doc(uid)
        .collection('workout_history')
        .add({
      "weekId": weekId,
      "completedDays": completed,
      "progressPercent": percent,
      "weight": weight,
      "createdAt": Timestamp.now(),
    });
  }
}

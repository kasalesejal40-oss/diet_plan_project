import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class WorkoutResetService {
  static final _firestore = FirebaseFirestore.instance;
  static final _auth = FirebaseAuth.instance;

  /// Call this ONCE when app opens or progress page loads
  static Future<void> checkAndResetWeeklyWorkouts() async {
    final user = _auth.currentUser;
    if (user == null) return;

    final docRef = _firestore.collection('workouts').doc(user.uid);
    final snapshot = await docRef.get();

    final currentWeek = _getWeekNumber(DateTime.now());

    if (!snapshot.exists) {
      // First time user → initialize
      await docRef.set({
        'lastResetWeek': currentWeek,
        'days': _defaultWorkoutDays(),
      });
      return;
    }

    final data = snapshot.data()!;
    final lastResetWeek = data['lastResetWeek'] ?? -1;

    if (lastResetWeek != currentWeek) {
      await _resetAllDays(docRef, currentWeek);
    }
  }

  static Future<void> _resetAllDays(
      DocumentReference docRef, int currentWeek) async {
    final Map<String, dynamic> resetDays = {};

    for (final day in _defaultWorkoutDays().keys) {
      resetDays['days.$day.completed'] = false;
    }

    await docRef.update({
      ...resetDays,
      'lastResetWeek': currentWeek,
    });
  }

  static Map<String, dynamic> _defaultWorkoutDays() {
    return {
      'Monday': {'name': 'Yoga', 'completed': false},
      'Tuesday': {'name': 'Light Cardio', 'completed': false},
      'Wednesday': {'name': 'Core', 'completed': false},
      'Thursday': {'name': 'Stretching', 'completed': false},
      'Friday': {'name': 'Strength', 'completed': false},
      'Saturday': {'name': 'HIIT', 'completed': false},
      'Sunday': {'name': 'Walking', 'completed': false},
    };
  }

  static int _getWeekNumber(DateTime date) {
    final weekOfYear = int.parse(DateFormat("w").format(date));
    return weekOfYear;
  }
}

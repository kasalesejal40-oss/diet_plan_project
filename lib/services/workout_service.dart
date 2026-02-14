/*import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  /// -------------------------------
  /// 🔹 WEEKLY RESET (AUTO)
  /// -------------------------------
  Future<void> resetWeeklyIfNeeded(String uid) async {
    final ref = _db.collection('users').doc(uid);
    final snap = await ref.get();

    final now = DateTime.now();
    final currentWeek = _weekNumber(now);

    final lastWeek = snap.data()?['lastWorkoutWeek'];

    if (lastWeek != currentWeek) {
      await ref.set({
        'lastWorkoutWeek': currentWeek,
        'weeklyStatus': {
          'Mon': false,
          'Tue': false,
          'Wed': false,
          'Thu': false,
          'Fri': false,
          'Sat': false,
          'Sun': false,
        }
      }, SetOptions(merge: true));
    }
  }

  int _weekNumber(DateTime date) {
    final firstDay = DateTime(date.year, 1, 1);
    return ((date.difference(firstDay).inDays + firstDay.weekday) / 7).ceil();
  }

  /// -------------------------------
  /// 🔹 WEEKLY STATUS STREAM
  /// -------------------------------
  Stream<Map<String, bool>> weeklyStatus(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((snap) {
      final data = snap.data();
      final map = data?['weeklyStatus'] as Map<String, dynamic>? ?? {};
      return map.map((k, v) => MapEntry(k, v as bool));
    });
  }

  /// -------------------------------
  /// 🔹 COMPLETE WORKOUT (BUTTON)
  /// -------------------------------
  Future<void> completeWorkout(String uid, String day) async {
    final ref = _db.collection('users').doc(uid);

    await ref.set({
      'weeklyStatus': {day: true}
    }, SetOptions(merge: true));

    await _updateWeeklyAchievements(uid);
  }

  /// -------------------------------
  /// 🔹 WEEKLY PROGRESS (GRAPH)
  /// -------------------------------
  Stream<int> weeklyProgress(String uid) {
    return weeklyStatus(uid).map(
      (data) => data.values.where((v) => v).length,
    );
  }

  /// -------------------------------
  /// 🔹 WEEKLY ACHIEVEMENTS
  /// -------------------------------
  Future<void> _updateWeeklyAchievements(String uid) async {
    final snap = await _db.collection('users').doc(uid).get();
    final weekly = snap.data()?['weeklyStatus'] as Map<String, dynamic>? ?? {};
    final completed = weekly.values.where((v) => v == true).length;

    if (completed == 7) {
      await _db.collection('users').doc(uid).collection('achievements').add({
        'type': 'Weekly',
        'title': 'Perfect Week',
        'date': Timestamp.now(),
      });
    }
  }

  /// -------------------------------
  /// 🔹 MONTHLY ACHIEVEMENTS
  /// -------------------------------
  Stream<QuerySnapshot<Map<String, dynamic>>> monthlyAchievements(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('monthlyAchievements')
        .orderBy('lastUpdated', descending: true)
        .snapshots();
  }
}
*/
import 'package:cloud_firestore/cloud_firestore.dart';

class WorkoutService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final List<String> days = const [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  /// Initialize week if not exists
  Future<void> initializeWeek(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();

    if (!doc.exists || doc.data()?['currentWeek'] == null) {
      Map<String, dynamic> week = {
        'weekStart': DateTime.now().toString().substring(0, 10),
      };

      for (var day in days) {
        week[day] = false;
      }

      await _db.collection('users').doc(uid).set({
        'currentWeek': week,
      }, SetOptions(merge: true));
    }
  }

  /// Weekly status stream
  Stream<Map<String, bool>> weeklyStatus(String uid) {
    return _db.collection('users').doc(uid).snapshots().map((doc) {
      final data = doc.data();
      if (data == null || data['currentWeek'] == null) {
        return {};
      }

      final week = Map<String, dynamic>.from(data['currentWeek']);

      return {
        for (var day in days) day: week[day] == true,
      };
    });
  }

  /// Complete workout
  Future<void> completeWorkout(String uid, String day) async {
    await _db.collection('users').doc(uid).update({
      'currentWeek.$day': true,
    });

    await _checkArchive(uid);
  }

  /// Get weekly progress %
  Future<int> getProgress(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    final data = doc.data();
    if (data == null || data['currentWeek'] == null) return 0;

    final week = Map<String, dynamic>.from(data['currentWeek']);

    int completed = 0;
    for (var day in days) {
      if (week[day] == true) completed++;
    }

    return ((completed / 7) * 100).round();
  }

  /// Archive week if 7 days completed
  Future<void> _checkArchive(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    final data = doc.data();
    if (data == null || data['currentWeek'] == null) return;

    final week = Map<String, dynamic>.from(data['currentWeek']);

    int completed = 0;
    for (var day in days) {
      if (week[day] == true) completed++;
    }

    if (completed == 7) {
      await _db.collection('users').doc(uid).collection('weeklyHistory').add({
        'weekStart': week['weekStart'],
        'completedDays': 7,
        'progressPercent': 100,
        'recordedAt': Timestamp.now(),
      });

      await _resetWeek(uid);
    }
  }

  /// Reset week
  Future<void> _resetWeek(String uid) async {
    Map<String, dynamic> newWeek = {
      'weekStart': DateTime.now().toString().substring(0, 10),
    };

    for (var day in days) {
      newWeek[day] = false;
    }

    await _db.collection('users').doc(uid).update({
      'currentWeek': newWeek,
    });
  }

  /// Save weight
  Future<void> saveWeight(String uid, double weight) async {
    await _db.collection('users').doc(uid).collection('weightHistory').add({
      'weight': weight,
      'date': Timestamp.now(),
    });
  }
}

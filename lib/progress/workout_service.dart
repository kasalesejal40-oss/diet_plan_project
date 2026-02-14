import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class WorkoutService {
  final _db = FirebaseFirestore.instance;

  /// Called when user taps COMPLETE
  Future<void> markDayComplete(String uid, String day) async {
    final now = DateTime.now();
    final monthKey = DateFormat('yyyy-MM').format(now);

    final monthRef = _db
        .collection('users')
        .doc(uid)
        .collection('monthlyAchievements')
        .doc(monthKey);

    await _db.runTransaction((tx) async {
      final snap = await tx.get(monthRef);
      int completed = 1;

      if (snap.exists) {
        completed = (snap['completedDays'] ?? 0) + 1;
      }

      String badge = _getMonthlyBadge(completed);

      tx.set(monthRef, {
        'completedDays': completed,
        'badge': badge,
        'lastUpdated': Timestamp.now(),
      });
    });
  }

  String _getMonthlyBadge(int days) {
    if (days >= 25) return 'Gold';
    if (days >= 15) return 'Silver';
    if (days >= 10) return 'Bronze';
    return 'Starter';
  }

  /// Monthly history stream
  Stream<QuerySnapshot> monthlyAchievements(String uid) {
    return _db
        .collection('users')
        .doc(uid)
        .collection('monthlyAchievements')
        .orderBy('lastUpdated', descending: true)
        .snapshots();
  }
}

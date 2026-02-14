import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StreakService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<void> updateStreak() async {
    final uid = _auth.currentUser!.uid;
    final ref = _db.collection('users').doc(uid);
    final snap = await ref.get();

    final today = DateTime.now();
    final last = (snap['lastWorkoutDate'] as Timestamp?)?.toDate();

    int streak = snap['streak'] ?? 0;

    if (last == null || today.difference(last).inDays > 1) {
      streak = 1;
    } else if (today.difference(last).inDays == 1) {
      streak++;
    }

    await ref.update({
      'streak': streak,
      'lastWorkoutDate': Timestamp.fromDate(today),
    });
  }
}

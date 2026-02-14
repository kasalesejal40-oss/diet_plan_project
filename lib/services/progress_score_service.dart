import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProgressScoreService {
  final _db = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  Future<int> getWeeklyScore() async {
    final uid = _auth.currentUser!.uid;

    final workouts = await _db.collection('workouts').doc(uid).get();
    final diet =
        await _db.collection('diet_logs').doc(uid).collection('entries').get();

    int workoutScore =
        workouts['days'].values.where((d) => d['completed'] == true).length *
            10;

    int dietScore = diet.docs.length * 5;

    return workoutScore + dietScore;
  }
}

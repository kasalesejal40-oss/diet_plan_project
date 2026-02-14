import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/goal_suggestion.dart';

class SuggestionService {
  final _db = FirebaseFirestore.instance;

  Future<GoalSuggestion?> getSuggestion(String goal) async {
    final doc = await _db.collection('goal_suggestions').doc(goal).get();

    if (!doc.exists) return null;

    return GoalSuggestion.fromMap(doc.data()!);
  }
}

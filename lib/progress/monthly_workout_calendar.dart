/*import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/workout_service.dart';

class MonthlyAchievementHistory extends StatelessWidget {
  MonthlyAchievementHistory({super.key});

  final uid = FirebaseAuth.instance.currentUser!.uid;
  final service = WorkoutService();

  IconData _icon(String badge) {
    switch (badge) {
      case 'Gold':
        return Icons.emoji_events;
      case 'Silver':
        return Icons.military_tech;
      case 'Bronze':
        return Icons.workspace_premium;
      default:
        return Icons.star_border;
    }
  }

  Color _color(String badge) {
    switch (badge) {
      case 'Gold':
        return Colors.amber;
      case 'Silver':
        return Colors.grey;
      case 'Bronze':
        return Colors.brown;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: service.monthlyAchievements(uid),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        final docs = snapshot.data!.docs;

        if (docs.isEmpty) {
          return const Text('No monthly achievements yet');
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Monthly Achievements',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...docs.map((doc) {
              final data = doc.data();
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _color(data['badge']),
                    child: Icon(_icon(data['badge']), color: Colors.white),
                  ),
                  title: Text(doc.id),
                  subtitle: Text('Completed ${data['completedDays']} days'),
                  trailing: Text(
                    data['badge'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}
*/
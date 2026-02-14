/*import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/workout_service.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MonthlyAchievementHistory extends StatelessWidget {
  MonthlyAchievementHistory({super.key});

  final uid = FirebaseAuth.instance.currentUser!.uid;
  final service = WorkoutService();

  IconData _badgeIcon(String badge) {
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

  Color _badgeColor(String badge) {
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
    return StreamBuilder(
      stream: service.monthlyAchievements(uid),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const CircularProgressIndicator();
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
              final month = doc.id;
              final days = doc['completedDays'];
              final badge = doc['badge'];

              return Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: _badgeColor(badge),
                    child: Icon(_badgeIcon(badge), color: Colors.white),
                  ),
                  title: Text(DateFormat('MMMM yyyy')
                      .format(DateTime.parse('$month-01'))),
                  subtitle: Text('Completed $days days'),
                  trailing: Text(
                    badge,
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
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreViewer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      appBar: AppBar(title: Text('Firestore Viewer')),
      body: StreamBuilder(
        stream: FirebaseFirestore.instance
            .collection('workouts')
            .doc(uid)
            .snapshots(),
        builder: (_, snapshot) {
          if (!snapshot.hasData) return CircularProgressIndicator();
          return Padding(
            padding: EdgeInsets.all(16),
            child: Text(snapshot.data!.data().toString()),
          );
        },
      ),
    );
  }
}

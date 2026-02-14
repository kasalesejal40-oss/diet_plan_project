import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/services/firestore_service.dart';
import 'package:sezz/models/user_profile.dart';
import 'package:sezz/screens/dashboard_page.dart';

class DashboardWrapper extends StatefulWidget {
  const DashboardWrapper({super.key}); // Fixed super parameter

  @override
  State<DashboardWrapper> createState() => _DashboardWrapperState();
}

class _DashboardWrapperState extends State<DashboardWrapper> {
  bool isLoading = true;
  UserProfile? userProfile;

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  Future<void> _loadUserProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    try {
      final profile = await FirestoreService().getUserProfile(user.uid);
      if (!mounted) return;
      setState(() {
        userProfile = profile;
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Error loading profile: $e");
      if (!mounted) return;
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (userProfile == null) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Profile not found'),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => _loadUserProfile(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    // Convert user profile data to match API requirements
    final String dietGoal = _convertGoal(userProfile!.goal);
    final String dietType = _getDietType(); // You can add this to profile later

    return DashboardPage(
      // This is now a widget, not a method call
      weight: userProfile!.weight,
      height: userProfile!.height / 100, // Convert cm to meters
      dietGoal: dietGoal,
      gender: userProfile!.gender,
      dietType: dietType,
      diseases: _convertDiseases(userProfile!.diseases),
    );
  }

  String _convertGoal(String goal) {
    switch (goal.toLowerCase()) {
      case 'lose':
        return 'Weight Loss';
      case 'gain':
        return 'Weight Gain';
      case 'maintain':
        return 'Maintain';
      default:
        return 'Maintain';
    }
  }

  String _getDietType() {
    // Default to Veg, you can add this to user profile later
    return 'Veg';
  }

  List<String> _convertDiseases(List<String> diseases) {
    // Map your disease names to API format
    Map<String, String> diseaseMap = {
      'Diabetes': 'Diabetes',
      'Blood Pressure': 'Heart',
      'Heart Disease': 'Heart',
      'Thyroid': 'Heart',
      'PCOS': 'PCOS',
    };

    return diseases
        .where((d) => d != 'None')
        .map((d) => diseaseMap[d] ?? d)
        .toSet()
        .toList();
  }
}

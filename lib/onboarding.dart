/*import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/models/user_profile.dart';
import 'package:sezz/services/firestore_service.dart';
import 'package:sezz/Authentication/main_bottom_nav.dart'; // Correct import

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // ================== USER INPUT DATA ==================
  int age = 0;
  double height = 0;
  double weight = 0;

  String gender = '';
  String goal = '';
  String dietType = ''; // ✅ NEW

  List<String> selectedDiseases = [];

  // ================== DISEASE LIST ==================
  final List<String> diseases = [
    'Diabetes',
    'Blood Pressure',
    'Heart Disease',
    'Thyroid',
    'PCOS',
    'None',
  ];

  // ================== HELPERS ==================
  void toggleDisease(String disease) {
    setState(() {
      if (selectedDiseases.contains(disease)) {
        selectedDiseases.remove(disease);
      } else {
        if (disease == 'None') {
          selectedDiseases.clear();
          selectedDiseases.add('None');
        } else {
          selectedDiseases.remove('None');
          selectedDiseases.add(disease);
        }
      }
    });
  }

  bool get isFormValid {
    return age > 0 &&
        height > 0 &&
        weight > 0 &&
        gender.isNotEmpty &&
        goal.isNotEmpty;
         dietType.isNotEmpty; // ✅ added validation
  }

  // ================== SAVE PROFILE ==================
  Future<void> saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final profile = UserProfile(
      uid: user.uid,
      email: user.email ?? '',
      age: age,
      height: height,
      weight: weight,
      gender: gender,
      goal: goal,
      diseases: selectedDiseases,
    );

    try {
      await FirestoreService().saveUserProfile(profile);

      if (!mounted) return; // Check mounted before navigation

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainBottomNav()),
      );
    } catch (e) {
      debugPrint('Error saving profile: $e');
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving profile: $e')),
      );
    }
  }

  // ================== UI ==================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tell us about you'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _numberField(
              label: 'Age',
              onChanged: (v) => age = int.tryParse(v) ?? 0,
            ),
            _numberField(
              label: 'Height (cm)',
              onChanged: (v) => height = double.tryParse(v) ?? 0,
            ),
            _numberField(
              label: 'Weight (kg)',
              onChanged: (v) => weight = double.tryParse(v) ?? 0,
            ),
            const SizedBox(height: 20),
            const Text(
              'Gender',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            _choiceRow(['Male', 'Female', 'Other'], gender, (value) {
              setState(() => gender = value);
            }),
            const SizedBox(height: 20),
            const Text(
              'Goal',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            _choiceRow(['Lose', 'Gain', 'Maintain'], goal, (value) {
              setState(() => goal = value);
            }),
            const SizedBox(height: 20),
            const Text(
              'Any Diseases?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            Wrap(
              spacing: 8,
              children: diseases.map((disease) {
                return ChoiceChip(
                  label: Text(disease),
                  selected: selectedDiseases.contains(disease),
                  onSelected: (_) => toggleDisease(disease),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isFormValid ? saveProfile : null,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Continue', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ================== REUSABLE WIDGETS ==================
  Widget _numberField({
    required String label,
    required Function(String) onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget _choiceRow(
    List<String> options,
    String selected,
    Function(String) onSelected,
  ) {
    return Wrap(
      spacing: 8,
      children: options.map((option) {
        return ChoiceChip(
          label: Text(option),
          selected: selected == option,
          onSelected: (_) => onSelected(option),
        );
      }).toList(),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/models/user_profile.dart';
import 'package:sezz/services/firestore_service.dart';
import 'package:sezz/Authentication/main_bottom_nav.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int age = 0;
  double height = 0;
  double weight = 0;

  String gender = '';
  String goal = '';
  String dietType = '';

  List<String> selectedDiseases = [];

  double bmi = 0.0;
  String bmiCategory = '';

  final List<String> diseases = [
    'Diabetes',
    'Blood Pressure',
    'Heart Disease',
    'Thyroid',
    'PCOS',
    'None',
  ];

  final List<String> dietOptions = ['Veg', 'Non-Veg', 'Vegan'];

  // ================= BMI CALCULATION =================
  void calculateBMI() {
    if (height > 0 && weight > 0) {
      double heightInMeter = height / 100;
      double result = weight / (heightInMeter * heightInMeter);

      setState(() {
        bmi = result;

        if (bmi < 18.5) {
          bmiCategory = "Underweight";
        } else if (bmi < 25) {
          bmiCategory = "Normal";
        } else if (bmi < 30) {
          bmiCategory = "Overweight";
        } else {
          bmiCategory = "Obese";
        }
      });
    }
  }

  void toggleDisease(String disease) {
    setState(() {
      if (selectedDiseases.contains(disease)) {
        selectedDiseases.remove(disease);
      } else {
        if (disease == 'None') {
          selectedDiseases.clear();
          selectedDiseases.add('None');
        } else {
          selectedDiseases.remove('None');
          selectedDiseases.add(disease);
        }
      }
    });
  }

  bool get isFormValid =>
      age > 0 &&
      height > 0 &&
      weight > 0 &&
      gender.isNotEmpty &&
      goal.isNotEmpty &&
      dietType.isNotEmpty;

  Future<void> saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final profile = UserProfile(
      uid: user.uid,
      name: user.displayName ?? '',
      email: user.email ?? '',
      age: age,
      height: height,
      weight: weight,
      gender: gender,
      goal: goal,
      dietType: dietType,
      diseases: selectedDiseases,
      bmi: bmi,
      bmiCategory: bmiCategory,
      bmiHistory: [
        {
          'date': DateTime.now().toIso8601String(),
          'bmi': bmi,
          'category': bmiCategory,
        }
      ],
      dietPreference: '', // You can add this to the form later
    );

    await FirestoreService().saveUserProfile(profile);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainBottomNav()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tell us about you"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE0F2F1),
              Color(0xFFB2DFDB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Card(
              elevation: 14,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _inputField("Age", (v) {
                      age = int.tryParse(v) ?? 0;
                    }),
                    _inputField("Height (cm)", (v) {
                      height = double.tryParse(v) ?? 0;
                      calculateBMI();
                    }),
                    _inputField("Weight (kg)", (v) {
                      weight = double.tryParse(v) ?? 0;
                      calculateBMI();
                    }),
                    const SizedBox(height: 10),
                    if (bmi > 0)
                      Text(
                        "BMI: ${bmi.toStringAsFixed(2)} ($bmiCategory)",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00695C),
                        ),
                      ),
                    const SizedBox(height: 20),
                    const Text("Gender",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    _choiceRow(['Male', 'Female', 'Other'], gender,
                        (v) => setState(() => gender = v)),
                    const SizedBox(height: 20),
                    const Text("Goal",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    _choiceRow(['Lose', 'Gain', 'Maintain'], goal,
                        (v) => setState(() => goal = v)),
                    const SizedBox(height: 20),
                    const Text("Diet Type",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    _dropdownField(dietOptions, dietType,
                        (v) => setState(() => dietType = v)),
                    const SizedBox(height: 20),
                    const Text("Any Diseases?",
                        style: TextStyle(fontWeight: FontWeight.bold)),
                    Wrap(
                      spacing: 8,
                      children: diseases.map((d) {
                        return ChoiceChip(
                          label: Text(d),
                          selected: selectedDiseases.contains(d),
                          onSelected: (_) => toggleDisease(d),
                          selectedColor: const Color(0xFF00695C),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: isFormValid ? saveProfile : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF00695C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "CONTINUE",
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _inputField(String hint, Function(String) onChanged) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget _dropdownField(
      List<String> items, String value, Function(String) onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonFormField<String>(
        value: value.isEmpty ? null : value,
        decoration: const InputDecoration(border: InputBorder.none),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: (v) => onChanged(v ?? ''),
      ),
    );
  }

  Widget _choiceRow(
      List<String> options, String selected, Function(String) onSelected) {
    return Wrap(
      spacing: 8,
      children: options.map((option) {
        return ChoiceChip(
          label: Text(option),
          selected: selected == option,
          selectedColor: const Color(0xFF00695C),
          onSelected: (_) => onSelected(option),
        );
      }).toList(),
    );
  }
}

/*import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/Authentication/main_bottom_nav.dart';

import '../services/firestore_service.dart';
import '../models/user_profile.dart';
import '../Authentication/dashboard_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _formKey = GlobalKey<FormState>();

  int age = 0;
  double height = 0;
  double weight = 0;
  String gender = 'Male';
  String goal = 'Maintain';

  List<String> selectedDiseases = [];

  bool isLoading = false;

  final List<String> diseaseOptions = [
    'Diabetes',
    'Blood Pressure',
    'Thyroid',
    'Heart Disease',
    'PCOS',
    'None',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Compltete Profile"),
        backgroundColor: const Color(0xFF2E7D32), // Dark green
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.white,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE8F5E9),
              Color(0xFF81C784)
            ], // Light green to medium green
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                const SizedBox(height: 40),

                const Text(
                  'Complete Your Profile',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Help us personalize your diet plan',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),

                const SizedBox(height: 30),

                _inputField(
                  label: 'Age',
                  icon: Icons.cake,
                  keyboardType: TextInputType.number,
                  onSaved: (v) => age = int.parse(v!),
                ),

                const SizedBox(height: 16),

                _inputField(
                  label: 'Height (cm)',
                  icon: Icons.height,
                  keyboardType: TextInputType.number,
                  onSaved: (v) => height = double.parse(v!),
                ),

                const SizedBox(height: 16),

                _inputField(
                  label: 'Weight (kg)',
                  icon: Icons.monitor_weight,
                  keyboardType: TextInputType.number,
                  onSaved: (v) => weight = double.parse(v!),
                ),

                const SizedBox(height: 16),

                // Gender Dropdown
                DropdownButtonFormField<String>(
                  value: gender,
                  decoration: _decoration('Gender', Icons.person),
                  items: const [
                    DropdownMenuItem(value: 'Male', child: Text('Male')),
                    DropdownMenuItem(value: 'Female', child: Text('Female')),
                    DropdownMenuItem(value: 'Other', child: Text('Other')),
                  ],
                  onChanged: (v) => setState(() => gender = v!),
                  validator: (v) => v == null ? 'Select gender' : null,
                ),

                const SizedBox(height: 16),

                // Goal Dropdown
                DropdownButtonFormField<String>(
                  value: goal,
                  decoration: _decoration('Goal', Icons.flag),
                  items: const [
                    DropdownMenuItem(value: 'Lose', child: Text('Lose Weight')),
                    DropdownMenuItem(value: 'Gain', child: Text('Gain Weight')),
                    DropdownMenuItem(
                        value: 'Maintain', child: Text('Maintain')),
                  ],
                  onChanged: (v) => setState(() => goal = v!),
                  validator: (v) => v == null ? 'Select goal' : null,
                ),

                const SizedBox(height: 16),

                // 🔹 Disease Multi-select Dropdown
                GestureDetector(
                  onTap: _selectDiseases,
                  child: InputDecorator(
                    decoration: _decoration('Diseases', Icons.medical_services),
                    child: Text(
                      selectedDiseases.isEmpty
                          ? 'Select diseases'
                          : selectedDiseases.join(', '),
                      style: TextStyle(
                        color: selectedDiseases.isEmpty
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Button
                GestureDetector(
                  onTap: isLoading ? null : _submit,
                  child: Container(
                    height: 55,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xFF2E7D32),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    alignment: Alignment.center,
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'Continue',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w600),
                          ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------- WIDGETS ----------------

  Widget _inputField({
    required String label,
    required IconData icon,
    required TextInputType keyboardType,
    required Function(String?) onSaved,
  }) {
    return TextFormField(
      keyboardType: keyboardType,
      decoration: _decoration(label, icon),
      validator: (v) => v == null || v.isEmpty ? 'Required' : null,
      onSaved: onSaved,
    );
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    );
  }

  // ---------------- DISEASE SELECTOR ----------------

  Future<void> _selectDiseases() async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select Diseases'),
          content: StatefulBuilder(
            builder: (context, setStateDialog) {
              return SingleChildScrollView(
                child: Column(
                  children: diseaseOptions.map((disease) {
                    return CheckboxListTile(
                      title: Text(disease),
                      value: selectedDiseases.contains(disease),
                      onChanged: (checked) {
                        setStateDialog(() {
                          if (checked == true) {
                            if (disease == 'None') {
                              selectedDiseases.clear();
                              selectedDiseases.add('None');
                            } else {
                              selectedDiseases.remove('None');
                              selectedDiseases.add(disease);
                            }
                          } else {
                            selectedDiseases.remove(disease);
                          }
                        });
                        setState(() {});
                      },
                    );
                  }).toList(),
                ),
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  }

  // ---------------- SUBMIT ----------------

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    _formKey.currentState!.save();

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

      // ✅ THIS IS THE LINE YOU ASKED ABOUT
      diseases: selectedDiseases,
    );

    await FirestoreService().saveUserProfile(profile);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainBottomNav()),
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
  // ================= USER DATA =================
  String name = '';
  int age = 0;
  double height = 0;
  double weight = 0;

  String gender = '';
  String goal = '';
  String dietType = '';

  List<String> selectedDiseases = [];

  final List<String> diseases = [
    'Diabetes',
    'Blood Pressure',
    'Heart Disease',
    'Thyroid',
    'PCOS',
    'None',
  ];

  final List<String> dietOptions = [
    'Veg',
    'Non-Veg',
    'Vegan',
  ];

  // ================= BMI =================
  double calculateBMI() {
    if (height == 0 || weight == 0) return 0;
    double h = height / 100;
    return weight / (h * h);
  }

  String getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 24.9) return "Normal";
    if (bmi < 29.9) return "Overweight";
    return "Obese";
  }

  bool get isFormValid =>
      name.isNotEmpty &&
      age > 0 &&
      height > 0 &&
      weight > 0 &&
      gender.isNotEmpty &&
      goal.isNotEmpty &&
      dietType.isNotEmpty;

  // ================= SAVE PROFILE =================
  Future<void> saveProfile() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    double bmiValue = calculateBMI();
    String bmiCategoryValue = getBMICategory(bmiValue);

    final profile = UserProfile(
      uid: user.uid,
      name: name,
      email: user.email ?? '',
      age: age,
      height: height,
      weight: weight,
      gender: gender,
      goal: goal,
      dietType: dietType,
      diseases: selectedDiseases,
      bmi: bmiValue,
      bmiCategory: bmiCategoryValue,
      bmiHistory: [
        {
          'date': DateTime.now().toIso8601String(),
          'bmi': bmiValue,
          'category': bmiCategoryValue,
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

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Your Profile"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0F2F1), Color(0xFFB2DFDB)],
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
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // ICON
                    const Icon(
                      Icons.person_outline,
                      size: 48,
                      color: Color(0xFF00695C),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Personal Details",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    const Text(
                      "Help us create your personalized diet plan",
                      style: TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 25),

                    _inputField("Full Name", (v) => name = v),

                    _inputNumber("Age", (v) => age = int.tryParse(v) ?? 0),

                    _inputNumber(
                        "Height (cm)", (v) => height = double.tryParse(v) ?? 0),

                    _inputNumber(
                        "Weight (kg)", (v) => weight = double.tryParse(v) ?? 0),

                    const SizedBox(height: 15),

                    _dropdown("Gender", ["Male", "Female", "Other"], gender,
                        (v) => setState(() => gender = v!)),

                    _dropdown("Goal", ["Lose", "Gain", "Maintain"], goal,
                        (v) => setState(() => goal = v!)),

                    _dropdown("Diet Type", dietOptions, dietType,
                        (v) => setState(() => dietType = v!)),

                    const SizedBox(height: 20),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Any Medical Conditions?",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.grey[700]),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Wrap(
                      spacing: 8,
                      children: diseases.map((d) {
                        return ChoiceChip(
                          label: Text(d),
                          selected: selectedDiseases.contains(d),
                          selectedColor: const Color(0xFF00695C),
                          labelStyle: TextStyle(
                            color: selectedDiseases.contains(d)
                                ? Colors.white
                                : Colors.black,
                          ),
                          onSelected: (_) {
                            setState(() {
                              if (selectedDiseases.contains(d)) {
                                selectedDiseases.remove(d);
                              } else {
                                selectedDiseases.add(d);
                              }
                            });
                          },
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
                          "SAVE & CONTINUE",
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

  // ================= INPUT STYLES =================

  Widget _inputField(String hint, Function(String) onChanged) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
        ),
        onChanged: onChanged,
      ),
    );
  }

  Widget _inputNumber(String hint, Function(String) onChanged) {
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

  Widget _dropdown(String label, List<String> items, String value,
      Function(String?) onChanged) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F2F1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonFormField<String>(
        value: value.isEmpty ? null : value,
        decoration: const InputDecoration(border: InputBorder.none),
        hint: Text(label),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}

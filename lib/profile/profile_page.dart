/*
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_profile.dart';
import 'package:sezz/Authentication/login.dart' as auth;

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditing = false;

  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();
  final genderController = TextEditingController();
  final goalController = TextEditingController();

  @override
  void dispose() {
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    genderController.dispose();
    goalController.dispose();
    super.dispose();
  }

  double _calculateBMI(double heightCm, double weightKg) {
    final heightM = heightCm / 100;
    return weightKg / (heightM * heightM);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Center(child: Text("User not logged in"));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.save : Icons.edit),
            onPressed: () async {
              if (isEditing) {
                await FirebaseFirestore.instance
                    .collection('users')
                    .doc(user.uid)
                    .update({
                  'age': int.parse(ageController.text),
                  'height': double.parse(heightController.text),
                  'weight': double.parse(weightController.text),
                  'gender': genderController.text,
                  'goal': goalController.text,
                });
              }
              setState(() => isEditing = !isEditing);
            },
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE8F5E9), Color(0xFF81C784)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final data = snapshot.data!.data() as Map<String, dynamic>;
            final profile = UserProfile.fromMap(data);

            ageController.text = profile.age.toString();
            heightController.text = profile.height.toString();
            weightController.text = profile.weight.toString();
            genderController.text = profile.gender;
            goalController.text = profile.goal;

            final bmi = _calculateBMI(profile.height, profile.weight);

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _profileHeader(profile.email),
                  const SizedBox(height: 20),
                  _editableCard("Age", ageController),
                  _editableCard("Height (cm)", heightController),
                  _editableCard("Weight (kg)", weightController),
                  _editableCard("Gender", genderController),
                  _editableCard("Goal", goalController),
                  _infoCard("BMI", bmi.toStringAsFixed(2)),
                  _infoCard(
                    "Diseases",
                    profile.diseases.isEmpty
                        ? "None"
                        : profile.diseases.join(", "),
                  ),
                  const SizedBox(height: 30),
                  _logoutButton(context),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  // ================= UI =================

  Widget _profileHeader(String email) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 40,
            backgroundColor: Color(0xFF2E7D32),
            child: Icon(Icons.person, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            email,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
        ],
      ),
    );
  }

  Widget _editableCard(String label, TextEditingController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 15,
                color: Color(0xFF388E3C),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: isEditing
                ? TextField(
                    controller: controller,
                    textAlign: TextAlign.end,
                  )
                : Text(
                    controller.text,
                    textAlign: TextAlign.end,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              color: Color(0xFF388E3C),
              fontWeight: FontWeight.w600,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2E7D32),
            ),
          ),
        ],
      ),
    );
  }

  Widget _logoutButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2E7D32),
        ),
        icon: const Icon(Icons.logout, color: Colors.white),
        label: const Text(
          "Logout",
          style: TextStyle(color: Colors.white),
        ),
        onPressed: () async {
          await FirebaseAuth.instance.signOut();
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const auth.LoginScreen()),
            (route) => false,
          );
        },
      ),
    );
  }
}*/

/*
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_profile.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: Colors.green,
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("Profile not found"));
          }

          try {
            final doc = snapshot.data!;
            final profile = UserProfile.fromMap(
              doc.id,
              doc.data() as Map<String, dynamic>,
            );

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildCard("Name", profile.name),
                  _buildCard("Email", profile.email),
                  _buildCard("Age", profile.age.toString()),
                  _buildCard("Gender", profile.gender),
                  _buildCard("Height", "${profile.height} cm"),
                  _buildCard("Weight", "${profile.weight} kg"),
                  _buildCard("Goal", profile.goal),
                  _buildCard("Diet Type", profile.dietType),
                  _buildCard(
                    "Diseases",
                    profile.diseases.isEmpty
                        ? "None"
                        : profile.diseases.join(", "),
                  ),
                ],
              ),
            );
          } catch (e) {
            return Center(
              child: Text(
                "Error loading profile:\n$e",
                textAlign: TextAlign.center,
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildCard(String title, String value) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(value),
      ),
    );
  }
}
*/
/*
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _formKey = GlobalKey<FormState>();
  bool isEditing = false;

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  String selectedGender = "Male";
  String selectedGoal = "Maintain";
  String selectedDiet = "Veg";
  List<String> selectedDiseases = [];

  final genderList = ["Male", "Female"];
  final goalList = ["Lose", "Gain", "Maintain"];
  final dietList = ["Veg", "Non-Veg", "Vegan"];
  final diseaseList = ["Diabetes", "Thyroid", "PCOS", "Heart Issue"];

  double bmi = 0;
  String bmiCategory = "";

  @override
  void initState() {
    super.initState();
    heightController.addListener(calculateBMI);
    weightController.addListener(calculateBMI);
  }

  void calculateBMI() {
    final h = double.tryParse(heightController.text) ?? 0;
    final w = double.tryParse(weightController.text) ?? 0;

    if (h > 0 && w > 0) {
      final meter = h / 100;
      final value = w / (meter * meter);

      setState(() {
        bmi = value;
        if (value < 18.5) {
          bmiCategory = "Underweight";
        } else if (value < 25) {
          bmiCategory = "Normal";
        } else if (value < 30) {
          bmiCategory = "Overweight";
        } else {
          bmiCategory = "Obese";
        }
      });
    }
  }

  Future<void> saveProfile(String uid) async {
    final data = {
      "name": nameController.text.trim(),
      "age": int.tryParse(ageController.text) ?? 0,
      "height": double.tryParse(heightController.text) ?? 0,
      "weight": double.tryParse(weightController.text) ?? 0,
      "gender": selectedGender,
      "goal": selectedGoal,
      "dietType": selectedDiet,
      "diseases": selectedDiseases,
      "bmi": bmi,
      "bmiCategory": bmiCategory,
      "updatedAt": Timestamp.now(),
    };

    // Save history
    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .collection("history")
        .add(data);

    // Update main profile
    await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .set(data, SetOptions(merge: true));

    setState(() => isEditing = false);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      backgroundColor: Colors.green.shade50,
      appBar: AppBar(
        backgroundColor: Colors.green,
        elevation: 0,
        title: const Text("My Profile"),
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.close : Icons.edit),
            onPressed: () => setState(() => isEditing = !isEditing),
          )
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final raw = snapshot.data!.data() as Map<String, dynamic>?;

          if (raw != null && !isEditing) {
            nameController.text = raw["name"] ?? "";
            ageController.text = (raw["age"] ?? "").toString();
            heightController.text = (raw["height"] ?? "").toString();
            weightController.text = (raw["weight"] ?? "").toString();

            selectedGender =
                genderList.contains(raw["gender"]) ? raw["gender"] : "Male";
            selectedGoal =
                goalList.contains(raw["goal"]) ? raw["goal"] : "Maintain";
            selectedDiet =
                dietList.contains(raw["dietType"]) ? raw["dietType"] : "Veg";

            final diseaseData = raw["diseases"];
            if (diseaseData is List) {
              selectedDiseases =
                  List<String>.from(diseaseData.map((e) => e.toString()));
            } else {
              selectedDiseases = [];
            }

            bmi = (raw["bmi"] ?? 0).toDouble();
            bmiCategory = raw["bmiCategory"] ?? "";
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                /// PROFILE HEADER (Login style)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    children: [
                      const CircleAvatar(
                        radius: 40,
                        backgroundColor: Colors.white,
                        child:
                            Icon(Icons.person, size: 45, color: Colors.green),
                      ),
                      const SizedBox(height: 10),
                      Text(user.email ?? "",
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16)),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                /// FORM CARD
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(color: Colors.grey.shade300, blurRadius: 8)
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        buildField("Name", nameController),
                        buildField("Age", ageController,
                            type: TextInputType.number),
                        buildField("Height (cm)", heightController,
                            type: TextInputType.number),
                        buildField("Weight (kg)", weightController,
                            type: TextInputType.number),

                        buildDropdown("Gender", selectedGender, genderList,
                            (val) => setState(() => selectedGender = val!)),

                        buildDropdown("Goal", selectedGoal, goalList,
                            (val) => setState(() => selectedGoal = val!)),

                        buildDropdown("Diet Type", selectedDiet, dietList,
                            (val) => setState(() => selectedDiet = val!)),

                        const SizedBox(height: 10),

                        const Align(
                            alignment: Alignment.centerLeft,
                            child: Text("Diseases",
                                style: TextStyle(fontWeight: FontWeight.bold))),

                        ...diseaseList.map((disease) => CheckboxListTile(
                              value: selectedDiseases.contains(disease),
                              title: Text(disease),
                              onChanged: (val) {
                                setState(() {
                                  val!
                                      ? selectedDiseases.add(disease)
                                      : selectedDiseases.remove(disease);
                                });
                              },
                            )),

                        const SizedBox(height: 15),

                        /// BMI DISPLAY
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: Colors.green.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              const Text("BMI",
                                  style:
                                      TextStyle(fontWeight: FontWeight.bold)),
                              const SizedBox(height: 5),
                              Text(
                                bmi == 0
                                    ? "Enter height & weight"
                                    : "${bmi.toStringAsFixed(2)} ($bmiCategory)",
                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        if (isEditing)
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 15),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12))),
                              onPressed: () => saveProfile(user.uid),
                              child: const Text("Save Profile"),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                /// HISTORY SECTION
                const Align(
                    alignment: Alignment.centerLeft,
                    child: Text("History",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold))),

                StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection("users")
                      .doc(user.uid)
                      .collection("history")
                      .orderBy("updatedAt", descending: true)
                      .limit(5)
                      .snapshots(),
                  builder: (context, historySnapshot) {
                    if (!historySnapshot.hasData) {
                      return const SizedBox();
                    }

                    return Column(
                      children: historySnapshot.data!.docs.map((doc) {
                        final data = doc.data() as Map<String, dynamic>;
                        return Card(
                          child: ListTile(
                            title: Text(
                                "BMI: ${data["bmi"]?.toStringAsFixed(2) ?? ""}"),
                            subtitle: Text("Weight: ${data["weight"]} kg"),
                          ),
                        );
                      }).toList(),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget buildField(String label, TextEditingController controller,
      {TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget buildDropdown(String label, String value, List<String> items,
      Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: items.contains(value) ? value : items.first,
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }
}
*/
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sezz/models/user_profile.dart';
import 'package:sezz/Authentication/login.dart' as auth;

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditing = false;

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  String gender = '';
  String goal = '';
  String dietType = '';

  @override
  void dispose() {
    nameController.dispose();
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  double _calculateBMI(double heightCm, double weightKg) {
    double h = heightCm / 100;
    return weightKg / (h * h);
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }

  Future<void> _saveProfile(String uid) async {
    double height = double.tryParse(heightController.text) ?? 0;
    double weight = double.tryParse(weightController.text) ?? 0;
    int age = int.tryParse(ageController.text) ?? 0;

    double bmi = _calculateBMI(height, weight);
    String category = _getBMICategory(bmi);

    Map<String, dynamic> historyEntry = {
      "date": DateTime.now(),
      "age": age,
      "weight": weight,
      "goal": goal,
      "bmi": bmi,
      "bmiCategory": category,
    };

    await FirebaseFirestore.instance.collection('users').doc(uid).update({
      "name": nameController.text,
      "age": age,
      "height": height,
      "weight": weight,
      "gender": gender,
      "goal": goal,
      "dietType": dietType,
      "bmi": bmi,
      "bmiCategory": category,
      "bmiHistory": FieldValue.arrayUnion([historyEntry]),
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("User not logged in")),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(isEditing ? Icons.save : Icons.edit),
            onPressed: () async {
              if (isEditing) {
                await _saveProfile(user.uid);
              }
              setState(() => isEditing = !isEditing);
            },
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFE0F2F1), Color(0xFFB2DFDB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: StreamBuilder<DocumentSnapshot>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .doc(user.uid)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            final data = snapshot.data!.data() as Map<String, dynamic>;
            final profile = UserProfile.fromMap(data);

            nameController.text = profile.name;
            ageController.text = profile.age.toString();
            heightController.text = profile.height.toString();
            weightController.text = profile.weight.toString();
            gender = profile.gender;
            goal = profile.goal;
            dietType = profile.dietType;

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // ===== PROFILE HEADER =====
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.95),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 40,
                          backgroundColor: Color(0xFF00695C),
                          child:
                              Icon(Icons.person, size: 40, color: Colors.white),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          profile.email,
                          style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF00695C)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  _editableField("Name", nameController),
                  _editableField("Age", ageController),
                  _editableField("Height (cm)", heightController),
                  _editableField("Weight (kg)", weightController),

                  _infoCard("Gender", gender),
                  _infoCard("Goal", goal),
                  _infoCard("Diet Type", dietType),

                  const SizedBox(height: 10),

                  _infoCard(
                    "BMI",
                    "${profile.bmi.toStringAsFixed(2)} (${profile.bmiCategory})",
                  ),

                  const SizedBox(height: 20),

                  // ===== BMI HISTORY =====
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "BMI History",
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF00695C)),
                    ),
                  ),

                  const SizedBox(height: 10),

                  ...profile.bmiHistory.map((entry) {
                    return Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        title: Text(
                            "BMI: ${entry['bmi'].toStringAsFixed(2)} (${entry['bmiCategory']})"),
                        subtitle: Text(
                            "Age: ${entry['age']} | Goal: ${entry['goal']}"),
                      ),
                    );
                  }).toList(),

                  const SizedBox(height: 30),

                  // ===== LOGOUT =====
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF00695C),
                      ),
                      icon: const Icon(Icons.logout, color: Colors.white),
                      label: const Text("Logout",
                          style: TextStyle(color: Colors.white)),
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const auth.LoginScreen()),
                          (route) => false,
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _editableField(String label, TextEditingController controller) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label)),
          Expanded(
            child: isEditing
                ? TextField(
                    controller: controller,
                    textAlign: TextAlign.end,
                  )
                : Text(
                    controller.text,
                    textAlign: TextAlign.end,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

/*
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/Authentication/login.dart';
import 'package:sezz/Authentication/signup.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Diet Planner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                );
              }
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 20),
            _buildStatsRow(),
            const SizedBox(height: 20),
            _buildMenuGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Welcome 👋',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            user?.email ?? 'User',
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 8),
          const Text(
            'Let’s plan your healthy meals today!',
            style: TextStyle(fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _statCard('Calories', '1800 kcal'),
        const SizedBox(width: 12),
        _statCard('Water', '2.5 L'),
        const SizedBox(width: 12),
        _statCard('Steps', '6,200'),
      ],
    );
  }

  Widget _statCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 6,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _menuCard(
          icon: Icons.restaurant_menu,
          title: 'Meal Plan',
          onTap: () {
            Navigator.pushNamed(context, '/mealPlan');
          },
        ),
        _menuCard(
          icon: Icons.fitness_center,
          title: 'Workout',
          onTap: () {
            Navigator.pushNamed(context, '/workout');
          },
        ),
        _menuCard(
          icon: Icons.water_drop,
          title: 'Water Tracker',
          onTap: () {
            Navigator.pushNamed(context, '/water');
          },
        ),
        _menuCard(
          icon: Icons.person,
          title: 'Profile',
          onTap: () {
            Navigator.pushNamed(context, '/profile');
          },
        ),
      ],
    );
  }

  Widget _menuCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.green.shade50,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.green),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}*/
/*
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/Authentication/login.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final User? user = FirebaseAuth.instance.currentUser;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: const Text(
          'Diet Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                );
              }
            },
          )
        ],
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _welcomeCard(),
              const SizedBox(height: 20),
              _statsRow(),
              const SizedBox(height: 24),
              _sectionTitle("Recommended Meals"),
              const SizedBox(height: 12),
              _mealScroll(),
              const SizedBox(height: 24),
              _sectionTitle("Quick Actions"),
              const SizedBox(height: 12),
              _menuGrid(context),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- WELCOME CARD ----------------

  Widget _welcomeCard() {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Welcome 👋",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              user?.email ?? "User",
              style: const TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 10),
            const Text(
              "Let’s plan your healthy meals today!",
              style: TextStyle(fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- STATS ----------------

  Widget _statsRow() {
    return Row(
      children: [
        _statCard("Calories", "1800 kcal"),
        const SizedBox(width: 12),
        _statCard("Water", "2.5 L"),
        const SizedBox(width: 12),
        _statCard("Steps", "6,200"),
      ],
    );
  }

  Widget _statCard(String title, String value) {
    return Expanded(
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- MEALS (HORIZONTAL) ----------------

  Widget _mealScroll() {
    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _mealCard("Breakfast", Icons.breakfast_dining, "Oats & Fruits"),
          _mealCard("Lunch", Icons.lunch_dining, "Grilled Veg Bowl"),
          _mealCard("Dinner", Icons.dinner_dining, "Soup & Salad"),
        ],
      ),
    );
  }

  Widget _mealCard(String title, IconData icon, String desc) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 36, color: const Color(0xFF00695C)),
              const SizedBox(height: 12),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                desc,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- MENU GRID ----------------

  Widget _menuGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: [
        _menuCard(Icons.restaurant_menu, "Meal Plan", () {
          Navigator.pushNamed(context, '/mealPlan');
        }),
        _menuCard(Icons.fitness_center, "Workout", () {
          Navigator.pushNamed(context, '/workout');
        }),
        _menuCard(Icons.water_drop, "Water Tracker", () {
          Navigator.pushNamed(context, '/water');
        }),
        _menuCard(Icons.person, "Profile", () {
          Navigator.pushNamed(context, '/profile');
        }),
      ],
    );
  }

  Widget _menuCard(IconData icon, String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: const Color(0xFF00695C)),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- SECTION TITLE ----------------

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
*/
/*
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:sezz/Authentication/login.dart';
import '../services/meal_api_service.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final User? user = FirebaseAuth.instance.currentUser;

  String breakfast = "Loading...";
  String lunch = "Loading...";
  String dinner = "Loading...";
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    try {
      final b = await MealApiService.getMeal(
        dietPlan: "balanced",
        mealType: "Breakfast",
      );
      final l = await MealApiService.getMeal(
        dietPlan: "balanced",
        mealType: "Lunch",
      );
      final d = await MealApiService.getMeal(
        dietPlan: "balanced",
        mealType: "Dinner",
      );

      setState(() {
        breakfast = b;
        lunch = l;
        dinner = d;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        breakfast = "Error";
        lunch = "Error";
        dinner = "Error";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Diet Planner"),
        backgroundColor: const Color(0xFF00695C),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              }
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _welcomeCard(),
              const SizedBox(height: 24),
              _sectionTitle("Recommended Meals"),
              const SizedBox(height: 12),
              _mealScroll(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _mealScroll() {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SizedBox(
      height: 150,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          _mealCard("Breakfast", Icons.breakfast_dining, breakfast),
          _mealCard("Lunch", Icons.lunch_dining, lunch),
          _mealCard("Dinner", Icons.dinner_dining, dinner),
        ],
      ),
    );
  }

  Widget _mealCard(String title, IconData icon, String desc) {
    return Container(
      width: 200,
      margin: const EdgeInsets.only(right: 12),
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 36, color: const Color(0xFF00695C)),
              const SizedBox(height: 12),
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              Text(desc, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _welcomeCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Welcome 👋",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(user?.email ?? "User",
                style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(text,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold));
  }
}
*/
/*
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:csv/csv.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({Key? key}) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool isLoading = true;

  Map<String, dynamic>? breakfast;
  Map<String, dynamic>? lunch;
  Map<String, dynamic>? dinner;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  // ================= LOAD MEALS =================
  Future<void> _loadMeals() async {
    try {
      final meals = await fetchMealsFromModel();

      if (!mounted) return;

      setState(() {
        breakfast = meals.firstWhere(
          (m) => m['meal_type'] == 'Breakfast',
          orElse: () => {},
        );
        lunch = meals.firstWhere(
          (m) => m['meal_type'] == 'Lunch',
          orElse: () => {},
        );
        dinner = meals.firstWhere(
          (m) => m['meal_type'] == 'Dinner',
          orElse: () => {},
        );
        isLoading = false;
      });
    } catch (e) {
      debugPrint("Meal load error: $e");
      if (!mounted) return;
      setState(() => isLoading = false);
    }
  }

  // ================= FETCH FROM CSV =================
  Future<List<Map<String, dynamic>>> fetchMealsFromModel() async {
    final csvData =
        await rootBundle.loadString('assets/diet_recommendation_dataset.csv');

    final rows = const CsvToListConverter().convert(csvData);

    final headers = rows.first.map((e) => e.toString()).toList();
    final data = rows.skip(1);

    return data.map((row) {
      return {for (int i = 0; i < headers.length; i++) headers[i]: row[i]};
    }).toList();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFF3F1),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Recommended Meals",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                      child: mealCard(
                          "Breakfast", breakfast, Icons.breakfast_dining)),
                  const SizedBox(width: 12),
                  Expanded(child: mealCard("Lunch", lunch, Icons.lunch_dining)),
                  const SizedBox(width: 12),
                  Expanded(
                      child: mealCard("Dinner", dinner, Icons.dinner_dining)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= MEAL CARD =================
  Widget mealCard(String title, Map<String, dynamic>? meal, IconData icon) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: isLoading
          ? const Center(child: Text("Loading..."))
          : meal == null || meal!.isEmpty
              ? const Center(child: Text("No recommendation"))
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(icon, color: Colors.green, size: 28),
                    const SizedBox(height: 8),
                    Text(
                      title,
                      style: const TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      meal!['dish_name'].toString(),
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "${meal!['calories_kcal']} kcal",
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
    );
  }
}
*/

/*
import 'package:flutter/material.dart';
import 'package:sezz/services/diet_api_service.dart';

// ==================== MODELS ====================
class Dish {
  final String dishName;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final double fiber;
  final int servingSize;
  final double matchScore;

  Dish({
    required this.dishName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.fiber,
    required this.servingSize,
    required this.matchScore,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      dishName: json['Dish_Name'],
      calories: json['Calories_kcal'],
      protein: json['Protein_g'].toDouble(),
      carbs: json['Carbs_g'].toDouble(),
      fats: json['Fats_g'].toDouble(),
      fiber: json['Fiber_g'].toDouble(),
      servingSize: json['Serving_Size'],
      matchScore: json['match_score'].toDouble(),
    );
  }
}

class DietRecommendation {
  final double bmi;
  final List<Dish> breakfast;
  final List<Dish> lunch;
  final List<Dish> dinner;

  DietRecommendation({
    required this.bmi,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  factory DietRecommendation.fromJson(Map<String, dynamic> json) {
    return DietRecommendation(
      bmi: json['bmi'].toDouble(),
      breakfast: (json['recommendations']['Breakfast'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      lunch: (json['recommendations']['Lunch'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      dinner: (json['recommendations']['Dinner'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
    );
  }
}

// ==================== DASHBOARD PAGE WIDGET ====================
class DashboardPage extends StatefulWidget {
  final double weight;
  final double height;
  final String dietGoal;
  final String gender;
  final String dietType;
  final List<String> diseases;

  const DashboardPage({
    Key? key,
    required this.weight,
    required this.height,
    required this.dietGoal,
    required this.gender,
    required this.dietType,
    this.diseases = const [],
  }) : super(key: key);

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool isLoading = true;
  double? bmi;
  String? errorMessage;

  List<Dish> breakfast = [];
  List<Dish> lunch = [];
  List<Dish> dinner = [];

  final DietApiService _apiService = DietApiService();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  // ================= LOAD MEALS FROM API =================
  Future<void> _loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      // Check if API is running
      final isHealthy = await _apiService.checkHealth();
      if (!isHealthy) {
        throw Exception(
            'Cannot connect to recommendation server.\n\nPlease make sure:\n1. Python API is running (python app_api.py)\n2. You are using the correct IP address');
      }

      // Get recommendations
      final result = await _apiService.getRecommendations(
        weight: widget.weight,
        height: widget.height,
        dietGoal: widget.dietGoal,
        gender: widget.gender,
        dietType: widget.dietType,
        diseases: widget.diseases,
      );

      if (!mounted) return;

      final recommendation = DietRecommendation.fromJson(result);

      setState(() {
        bmi = recommendation.bmi;
        breakfast = recommendation.breakfast;
        lunch = recommendation.lunch;
        dinner = recommendation.dinner;
        isLoading = false;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('✓ Recommendations loaded successfully!'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      debugPrint("Meal load error: $e");
      if (!mounted) return;

      setState(() {
        isLoading = false;
        errorMessage = e.toString().replaceAll('Exception: ', '');
        // Calculate BMI locally if API fails
        bmi = widget.weight / (widget.height * widget.height);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString().replaceAll('Exception: ', '')}'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 5),
          action: SnackBarAction(
            label: 'Retry',
            textColor: Colors.white,
            onPressed: _loadMeals,
          ),
        ),
      );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFDFF3F1),
      appBar: AppBar(
        title: const Text('Your Diet Plan'),
        backgroundColor: Colors.green,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: isLoading ? null : _loadMeals,
            tooltip: 'Refresh recommendations',
          ),
        ],
      ),
      body: SafeArea(
        child: isLoading
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text(
                      'Loading your personalized meal plan...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // BMI Card
                    if (bmi != null) _buildBMICard(),
                    const SizedBox(height: 24),

                    // User Info
                    _buildInfoCard(),
                    const SizedBox(height: 24),

                    // Error Message (if any)
                    if (errorMessage != null) _buildErrorCard(),

                    // Recommended Meals Title
                    const Text(
                      "Recommended Meals",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Meal Cards Row
                    Row(
                      children: [
                        Expanded(
                          child: _mealCard(
                            "Breakfast",
                            breakfast.isNotEmpty ? breakfast[0] : null,
                            Icons.breakfast_dining,
                            Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _mealCard(
                            "Lunch",
                            lunch.isNotEmpty ? lunch[0] : null,
                            Icons.lunch_dining,
                            Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _mealCard(
                            "Dinner",
                            dinner.isNotEmpty ? dinner[0] : null,
                            Icons.dinner_dining,
                            Colors.purple,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Detailed Recommendations
                    if (breakfast.isNotEmpty ||
                        lunch.isNotEmpty ||
                        dinner.isNotEmpty) ...[
                      _buildDetailedSection("Breakfast", breakfast,
                          Icons.breakfast_dining, Colors.orange),
                      const SizedBox(height: 16),
                      _buildDetailedSection(
                          "Lunch", lunch, Icons.lunch_dining, Colors.blue),
                      const SizedBox(height: 16),
                      _buildDetailedSection(
                          "Dinner", dinner, Icons.dinner_dining, Colors.purple),
                    ] else if (errorMessage == null)
                      _buildNoRecommendationsWidget(),
                  ],
                ),
              ),
      ),
    );
  }

  // ================= BMI CARD =================
  Widget _buildBMICard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.green, Colors.teal],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: [
          const Text(
            "Your BMI",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            bmi!.toStringAsFixed(2),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            _getBMICategory(bmi!),
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  // ================= ERROR CARD =================
  Widget _buildErrorCard() {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.red.shade50,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.red.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.error_outline, color: Colors.red.shade700),
              const SizedBox(width: 8),
              Text(
                'Connection Error',
                style: TextStyle(
                  color: Colors.red.shade700,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            errorMessage!,
            style: TextStyle(color: Colors.red.shade700),
          ),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _loadMeals,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
            ),
          ),
        ],
      ),
    );
  }

  // ================= INFO CARD =================
  Widget _buildInfoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Profile',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _infoRow('Weight', '${widget.weight} kg'),
          _infoRow('Height', '${(widget.height * 100).toStringAsFixed(0)} cm'),
          _infoRow('Goal', widget.dietGoal),
          _infoRow('Gender', widget.gender),
          _infoRow('Diet Type', widget.dietType),
          if (widget.diseases.isNotEmpty)
            _infoRow('Health Conditions', widget.diseases.join(', ')),
        ],
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600])),
          Flexible(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  // ================= MEAL CARD (SUMMARY) =================
  Widget _mealCard(String title, Dish? meal, IconData icon, Color color) {
    return Container(
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: meal == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: Colors.grey, size: 32),
                  const SizedBox(height: 8),
                  Text(
                    "No\n$title",
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: color, size: 28),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Expanded(
                  child: Text(
                    meal.dishName,
                    style: const TextStyle(fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${meal.calories} kcal",
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
    );
  }

  // ================= DETAILED SECTION =================
  Widget _buildDetailedSection(
      String mealType, List<Dish> dishes, IconData icon, Color color) {
    if (dishes.isEmpty) return const SizedBox.shrink();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: color, size: 24),
                const SizedBox(width: 12),
                Text(
                  mealType.toUpperCase(),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),
          ...dishes.asMap().entries.map((entry) {
            int idx = entry.key;
            Dish dish = entry.value;
            return _buildDishTile(dish, idx + 1, color);
          }).toList(),
        ],
      ),
    );
  }

  // ================= DISH TILE =================
  Widget _buildDishTile(Dish dish, int number, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade200),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Text(
              '$number',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish.dishName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _nutritionChip(
                      'Match',
                      '${dish.matchScore.toStringAsFixed(0)}%',
                      Colors.green,
                    ),
                    const SizedBox(width: 8),
                    _nutritionChip(
                      'Serving',
                      '${dish.servingSize}',
                      Colors.blue,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _nutritionInfo('Cal', '${dish.calories}', Colors.orange),
                    _nutritionInfo('P', '${dish.protein}g', Colors.red),
                    _nutritionInfo('C', '${dish.carbs}g', Colors.blue),
                    _nutritionInfo('F', '${dish.fats}g', Colors.purple),
                    _nutritionInfo('Fiber', '${dish.fiber}g', Colors.green),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= NUTRITION CHIP =================
  Widget _nutritionChip(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ================= NUTRITION INFO =================
  Widget _nutritionInfo(String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: TextStyle(
              fontSize: 11,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  // ================= NO RECOMMENDATIONS WIDGET =================
  Widget _buildNoRecommendationsWidget() {
    return Center(
      child: Column(
        children: [
          const SizedBox(height: 32),
          Icon(Icons.restaurant_menu, size: 64, color: Colors.grey[400]),
          const SizedBox(height: 16),
          Text(
            'No meal recommendations available',
            style: TextStyle(color: Colors.grey[600]),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _loadMeals,
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
          ),
        ],
      ),
    );
  }

  // ================= BMI CATEGORY =================
  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Normal weight';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }
}
*/

/*
import 'package:flutter/material.dart';
import 'package:sezz/services/diet_api_service.dart';

// ==================== MODELS ====================
class Dish {
  final String dishName;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final double fiber;
  final int servingSize;
  final double matchScore;

  Dish({
    required this.dishName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.fiber,
    required this.servingSize,
    required this.matchScore,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      dishName: json['Dish_Name'],
      calories: json['Calories_kcal'],
      protein: json['Protein_g'].toDouble(),
      carbs: json['Carbs_g'].toDouble(),
      fats: json['Fats_g'].toDouble(),
      fiber: json['Fiber_g'].toDouble(),
      servingSize: json['Serving_Size'],
      matchScore: json['match_score'].toDouble(),
    );
  }
}

class DietRecommendation {
  final double bmi;
  final List<Dish> breakfast;
  final List<Dish> lunch;
  final List<Dish> dinner;

  DietRecommendation({
    required this.bmi,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  factory DietRecommendation.fromJson(Map<String, dynamic> json) {
    return DietRecommendation(
      bmi: json['bmi'].toDouble(),
      breakfast: (json['recommendations']['Breakfast'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      lunch: (json['recommendations']['Lunch'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      dinner: (json['recommendations']['Dinner'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
    );
  }
}

// ==================== DASHBOARD ====================
class DashboardPage extends StatefulWidget {
  final double weight;
  final double height;
  final String dietGoal;
  final String gender;
  final String dietType;
  final List<String> diseases;

  const DashboardPage({
    super.key,
    required this.weight,
    required this.height,
    required this.dietGoal,
    required this.gender,
    required this.dietType,
    this.diseases = const [],
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool isLoading = true;
  double? bmi;
  String? errorMessage;

  List<Dish> breakfast = [];
  List<Dish> lunch = [];
  List<Dish> dinner = [];

  final DietApiService _apiService = DietApiService();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final isHealthy = await _apiService.checkHealth();
      if (!isHealthy) throw Exception("API not reachable");

      final result = await _apiService.getRecommendations(
        weight: widget.weight,
        height: widget.height,
        dietGoal: widget.dietGoal,
        gender: widget.gender,
        dietType: widget.dietType,
        diseases: widget.diseases,
      );

      final rec = DietRecommendation.fromJson(result);

      setState(() {
        bmi = rec.bmi;
        breakfast = rec.breakfast;
        lunch = rec.lunch;
        dinner = rec.dinner;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        bmi = widget.weight / (widget.height * widget.height);
        isLoading = false;
      });
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1),
      appBar: AppBar(
        title: const Text("Your Diet Plan"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _loadMeals,
          )
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (bmi != null) _bmiCard(),
                  const SizedBox(height: 20),
                  _profileCard(),
                  const SizedBox(height: 20),
                  _mealRow(),
                  const SizedBox(height: 24),
                  _details("Breakfast", breakfast),
                  _details("Lunch", lunch),
                  _details("Dinner", dinner),
                ],
              ),
            ),
    );
  }

  // ================= CARDS =================
  Widget _bmiCard() {
    return _card(
      child: Column(
        children: [
          const Text("Your BMI", style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          Text(
            bmi!.toStringAsFixed(2),
            style: const TextStyle(
                color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            _getBMICategory(bmi!),
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
      gradient: const LinearGradient(
        colors: [Color(0xFF00695C), Color(0xFF00897B)],
      ),
    );
  }

  Widget _profileCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Your Profile",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _row("Weight", "${widget.weight} kg"),
          _row("Height", "${(widget.height * 100).round()} cm"),
          _row("Goal", widget.dietGoal),
          _row("Gender", widget.gender),
          _row("Diet", widget.dietType),
        ],
      ),
    );
  }

  Widget _mealRow() {
    return Row(
      children: [
        Expanded(child: _mealCard("Breakfast", breakfast)),
        const SizedBox(width: 10),
        Expanded(child: _mealCard("Lunch", lunch)),
        const SizedBox(width: 10),
        Expanded(child: _mealCard("Dinner", dinner)),
      ],
    );
  }

  Widget _mealCard(String title, List<Dish> list) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            list.isEmpty ? "No data" : list.first.dishName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          if (list.isNotEmpty)
            Text("${list.first.calories} kcal",
                style: const TextStyle(
                    color: Color(0xFF00695C), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _details(String title, List<Dish> dishes) {
    if (dishes.isEmpty) return const SizedBox.shrink();

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Divider(),
          ...dishes.map(
            (d) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(d.dishName,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  Text(
                    "Cal ${d.calories} | P ${d.protein}g | C ${d.carbs}g | F ${d.fats}g",
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  // ================= HELPERS =================
  Widget _card({required Widget child, Gradient? gradient}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        color: gradient == null ? Colors.white : null,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: child,
    );
  }

  Widget _row(String l, String v) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l, style: TextStyle(color: Colors.grey[600])),
          Text(v, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }
}
*/
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:sezz/services/diet_api_service.dart';

/*
// ==================== MODELS ====================
class Dish {
  final String dishName;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final double fiber;
  final int servingSize;
  final double matchScore;

  Dish({
    required this.dishName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.fiber,
    required this.servingSize,
    required this.matchScore,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      dishName: json['Dish_Name'],
      calories: json['Calories_kcal'],
      protein: json['Protein_g'].toDouble(),
      carbs: json['Carbs_g'].toDouble(),
      fats: json['Fats_g'].toDouble(),
      fiber: json['Fiber_g'].toDouble(),
      servingSize: json['Serving_Size'],
      matchScore: json['match_score'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Dish_Name': dishName,
      'Calories_kcal': calories,
      'Protein_g': protein,
      'Carbs_g': carbs,
      'Fats_g': fats,
      'Fiber_g': fiber,
      'Serving_Size': servingSize,
      'match_score': matchScore,
    };
  }
}

class DietRecommendation {
  final double bmi;
  final List<Dish> breakfast;
  final List<Dish> lunch;
  final List<Dish> dinner;

  DietRecommendation({
    required this.bmi,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  factory DietRecommendation.fromJson(Map<String, dynamic> json) {
    return DietRecommendation(
      bmi: json['bmi'].toDouble(),
      breakfast: (json['recommendations']['Breakfast'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      lunch: (json['recommendations']['Lunch'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      dinner: (json['recommendations']['Dinner'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
    );
  }
}

class DietPlanHistory {
  final DateTime timestamp;
  final List<Dish> breakfast;
  final List<Dish> lunch;
  final List<Dish> dinner;

  DietPlanHistory({
    required this.timestamp,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'breakfast': breakfast.map((d) => d.toJson()).toList(),
      'lunch': lunch.map((d) => d.toJson()).toList(),
      'dinner': dinner.map((d) => d.toJson()).toList(),
    };
  }

  factory DietPlanHistory.fromJson(Map<String, dynamic> json) {
    return DietPlanHistory(
      timestamp: DateTime.parse(json['timestamp']),
      breakfast:
          (json['breakfast'] as List).map((d) => Dish.fromJson(d)).toList(),
      lunch: (json['lunch'] as List).map((d) => Dish.fromJson(d)).toList(),
      dinner: (json['dinner'] as List).map((d) => Dish.fromJson(d)).toList(),
    );
  }
}

// ==================== DASHBOARD ====================
class DashboardPage extends StatefulWidget {
  final double weight;
  final double height;
  final String dietGoal;
  final String gender;
  final String dietType;
  final List<String> diseases;

  const DashboardPage({
    super.key,
    required this.weight,
    required this.height,
    required this.dietGoal,
    required this.gender,
    required this.dietType,
    this.diseases = const [],
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool isLoading = true;
  bool isRefreshing = false;
  double? bmi;
  String? errorMessage;

  List<Dish> breakfast = [];
  List<Dish> lunch = [];
  List<Dish> dinner = [];

  List<DietPlanHistory> planHistory = [];

  final DietApiService _apiService = DietApiService();

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final isHealthy = await _apiService.checkHealth();
      if (!isHealthy) throw Exception("API not reachable");

      final result = await _apiService.getRecommendations(
        weight: widget.weight,
        height: widget.height,
        dietGoal: widget.dietGoal,
        gender: widget.gender,
        dietType: widget.dietType,
        diseases: widget.diseases,
      );

      final rec = DietRecommendation.fromJson(result);

      setState(() {
        bmi = rec.bmi;
        breakfast = rec.breakfast;
        lunch = rec.lunch;
        dinner = rec.dinner;
        isLoading = false;
      });

      // Add to history
      _addToHistory(rec.breakfast, rec.lunch, rec.dinner);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        bmi = widget.weight / (widget.height * widget.height);
        isLoading = false;
      });
    }
  }

  Future<void> _refreshMeals() async {
    setState(() {
      isRefreshing = true;
      errorMessage = null;
    });

    try {
      final isHealthy = await _apiService.checkHealth();
      if (!isHealthy) throw Exception("API not reachable");

      final result = await _apiService.getRecommendations(
        weight: widget.weight,
        height: widget.height,
        dietGoal: widget.dietGoal,
        gender: widget.gender,
        dietType: widget.dietType,
        diseases: widget.diseases,
      );

      final rec = DietRecommendation.fromJson(result);

      setState(() {
        breakfast = rec.breakfast;
        lunch = rec.lunch;
        dinner = rec.dinner;
        isRefreshing = false;
      });

      // Add to history
      _addToHistory(rec.breakfast, rec.lunch, rec.dinner);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isRefreshing = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to refresh: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  void _addToHistory(List<Dish> b, List<Dish> l, List<Dish> d) {
    setState(() {
      planHistory.insert(
        0,
        DietPlanHistory(
          timestamp: DateTime.now(),
          breakfast: b,
          lunch: l,
          dinner: d,
        ),
      );
    });
  }

  void _showHistory() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (context, scrollController) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 12),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Diet Plan History",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${planHistory.length} plans",
                      style: TextStyle(
                        color: Colors.grey[600],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),
              Expanded(
                child: planHistory.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.history,
                                size: 64, color: Colors.grey[300]),
                            const SizedBox(height: 16),
                            Text(
                              "No history yet",
                              style: TextStyle(
                                  color: Colors.grey[600], fontSize: 16),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: planHistory.length,
                        itemBuilder: (context, index) {
                          final plan = planHistory[index];
                          final isCurrent = index == 0;
                          return _historyCard(plan, isCurrent, index);
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _historyCard(DietPlanHistory plan, bool isCurrent, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isCurrent ? const Color(0xFFE0F2F1) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isCurrent ? const Color(0xFF00695C) : Colors.grey[200]!,
          width: isCurrent ? 2 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    isCurrent ? Icons.star : Icons.history,
                    color: isCurrent ? const Color(0xFF00695C) : Colors.grey,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    isCurrent ? "Current Plan" : "Plan #${index + 1}",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color:
                          isCurrent ? const Color(0xFF00695C) : Colors.black87,
                    ),
                  ),
                ],
              ),
              Text(
                _formatDateTime(plan.timestamp),
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _historyMealRow("Breakfast", plan.breakfast),
          const SizedBox(height: 8),
          _historyMealRow("Lunch", plan.lunch),
          const SizedBox(height: 8),
          _historyMealRow("Dinner", plan.dinner),
          if (!isCurrent) ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  setState(() {
                    breakfast = plan.breakfast;
                    lunch = plan.lunch;
                    dinner = plan.dinner;
                  });
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Diet plan restored! 🍽️'),
                      backgroundColor: Color(0xFF00695C),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.restore, size: 18),
                label: const Text("Restore this plan"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
          ]
        ],
      ),
    );
  }

  Widget _historyMealRow(String title, List<Dish> dishes) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 80,
          child: Text(
            title,
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          child: Text(
            dishes.isEmpty
                ? "No data"
                : dishes.map((d) => d.dishName).join(", "),
            style: const TextStyle(fontSize: 13),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  String _formatDateTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);

    if (diff.inMinutes < 1) return "Just now";
    if (diff.inMinutes < 60) return "${diff.inMinutes}m ago";
    if (diff.inHours < 24) return "${diff.inHours}h ago";
    if (diff.inDays < 7) return "${diff.inDays}d ago";

    return "${dt.day}/${dt.month}/${dt.year}";
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1),
      appBar: AppBar(
        title: const Text("Your Diet Plan"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: _showHistory,
            tooltip: 'View history',
          ),
          IconButton(
            icon: isRefreshing
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: Colors.white,
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.refresh),
            onPressed: isRefreshing ? null : _refreshMeals,
            tooltip: 'Generate new meal plan',
          ),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (errorMessage != null) _errorCard(),
                  if (bmi != null) _bmiCard(),
                  const SizedBox(height: 20),
                  _profileCard(),
                  const SizedBox(height: 20),
                  _mealRow(),
                  const SizedBox(height: 24),
                  _details("Breakfast", breakfast),
                  _details("Lunch", lunch),
                  _details("Dinner", dinner),
                ],
              ),
            ),
    );
  }

  // ================= CARDS =================
  Widget _errorCard() {
    return _card(
      child: Row(
        children: [
          const Icon(Icons.error_outline, color: Colors.orange),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Unable to fetch recommendations",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  "Showing fallback data",
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      color: Colors.orange[50],
    );
  }

  Widget _bmiCard() {
    return _card(
      child: Column(
        children: [
          const Text("Your BMI", style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          Text(
            bmi!.toStringAsFixed(2),
            style: const TextStyle(
                color: Colors.white, fontSize: 34, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            _getBMICategory(bmi!),
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
      gradient: const LinearGradient(
        colors: [Color(0xFF00695C), Color(0xFF00897B)],
      ),
    );
  }

  Widget _profileCard() {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Your Profile",
              style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          _row("Weight", "${widget.weight} kg"),
          _row("Height", "${(widget.height * 100).round()} cm"),
          _row("Goal", widget.dietGoal),
          _row("Gender", widget.gender),
          _row("Diet", widget.dietType),
          if (widget.diseases.isNotEmpty)
            _row("Health", widget.diseases.join(", ")),
        ],
      ),
    );
  }

  Widget _mealRow() {
    return Row(
      children: [
        Expanded(child: _mealCard("Breakfast", breakfast)),
        const SizedBox(width: 10),
        Expanded(child: _mealCard("Lunch", lunch)),
        const SizedBox(width: 10),
        Expanded(child: _mealCard("Dinner", dinner)),
      ],
    );
  }

  Widget _mealCard(String title, List<Dish> list) {
    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            list.isEmpty ? "No data" : list.first.dishName,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          if (list.isNotEmpty)
            Text("${list.first.calories} kcal",
                style: const TextStyle(
                    color: Color(0xFF00695C), fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _details(String title, List<Dish> dishes) {
    if (dishes.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: _card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  "${dishes.length} ${dishes.length == 1 ? 'option' : 'options'}",
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
            const Divider(),
            ...dishes.asMap().entries.map(
                  (entry) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: const Color(0xFF00695C),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  "${entry.key + 1}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(entry.value.dishName,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 32, top: 4),
                          child: Text(
                            "Cal ${entry.value.calories} | P ${entry.value.protein}g | C ${entry.value.carbs}g | F ${entry.value.fats}g | Fiber ${entry.value.fiber}g",
                            style: TextStyle(
                                color: Colors.grey[600], fontSize: 12),
                          ),
                        ),
                        if (entry.value.servingSize > 0)
                          Padding(
                            padding: const EdgeInsets.only(left: 32, top: 2),
                            child: Text(
                              "Serving: ${entry.value.servingSize}g",
                              style: TextStyle(
                                  color: Colors.grey[500],
                                  fontSize: 11,
                                  fontStyle: FontStyle.italic),
                            ),
                          ),
                      ],
                    ),
                  ),
                )
          ],
        ),
      ),
    );
  }

  // ================= HELPERS =================
  Widget _card({
    required Widget child,
    Gradient? gradient,
    Color? color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: gradient,
        color: gradient == null ? (color ?? Colors.white) : null,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6),
        ],
      ),
      child: child,
    );
  }

  Widget _row(String l, String v) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l, style: TextStyle(color: Colors.grey[600])),
          Expanded(
            child: Text(
              v,
              style: const TextStyle(fontWeight: FontWeight.w600),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }
}
*/
const String baseUrl = 'https://diet-api-dlzn.onrender.com';

// ==================== DASHBOARD ====================
class DashboardPage extends StatefulWidget {
  final double weight;
  final double height; // cm
  final String dietGoal;
  final String gender;
  final String dietType; // veg / nonveg
  final List<String> diseases;
  final int age;

  const DashboardPage({
    super.key,
    required this.weight,
    required this.height,
    required this.dietGoal,
    required this.gender,
    required this.dietType,
    this.diseases = const [],
    this.age = 25,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool isLoading = true;
  String? errorMessage;

  double? bmi;
  String breakfast = "";
  String lunch = "";
  String dinner = "";

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  // ==================== BMI ====================
  double calculateBMI(double weightKg, double heightCm) {
    final h = heightCm / 100;
    return weightKg / (h * h);
  }

  // ==================== LOAD MEALS ====================
  Future<void> _loadMeals() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      bmi = calculateBMI(widget.weight, widget.height);

      final dietCategory = await _predictDietCategory();

      breakfast = await _predictFood(
        dietCategory: dietCategory,
        meal: "breakfast",
      );

      lunch = await _predictFood(
        dietCategory: dietCategory,
        meal: "lunch",
      );

      dinner = await _predictFood(
        dietCategory: dietCategory,
        meal: "dinner",
      );

      setState(() => isLoading = false);
    } catch (e) {
      setState(() {
        errorMessage = e.toString();
        isLoading = false;
      });
    }
  }

  // ==================== API CALLS ====================
  Future<String> _predictDietCategory() async {
    final response = await http.post(
      Uri.parse('$baseUrl/predict_diet'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "age": widget.age,
        "gender": widget.gender,
        "weight": widget.weight,
        "height": widget.height,
        "bmi": bmi,
        "goal": widget.dietGoal,
        "diet": widget.dietType,
        "disease": widget.diseases.join(","),
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("predict_diet failed");
    }

    final data = jsonDecode(response.body);
    return data['diet_category'];
  }

  Future<String> _predictFood({
    required String dietCategory,
    required String meal,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/predict_food'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "diet_category": dietCategory,
        "diet": widget.dietType,
        "meal": meal,
      }),
    );

    if (response.statusCode != 200) {
      throw Exception("predict_food failed");
    }

    final data = jsonDecode(response.body);
    return data['recommended_food'];
  }

  // ==================== UI ====================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0F2F1),
      appBar: AppBar(
        title: const Text("Your Diet Plan"),
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
              ? Center(child: Text(errorMessage!))
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      _bmiCard(),
                      const SizedBox(height: 16),
                      _profileCard(),
                      const SizedBox(height: 20),
                      _mealCard("Breakfast", breakfast),
                      _mealCard("Lunch", lunch),
                      _mealCard("Dinner", dinner),
                    ],
                  ),
                ),
    );
  }

  // ==================== CARDS ====================
  Widget _bmiCard() => Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF00695C), Color(0xFF00897B)],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            const Text("Your BMI", style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 6),
            Text(
              bmi!.toStringAsFixed(2),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _getBMICategory(bmi!),
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
      );

  Widget _profileCard() => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Your Profile",
                  style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              _row("Age", "${widget.age}"),
              _row("Weight", "${widget.weight} kg"),
              _row("Height", "${widget.height} cm"),
              _row("Gender", widget.gender),
              _row("Goal", widget.dietGoal),
              _row("Diet", widget.dietType),
              if (widget.diseases.isNotEmpty)
                _row("Health", widget.diseases.join(", ")),
            ],
          ),
        ),
      );

  Widget _mealCard(String title, String food) => Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: ListTile(
          title:
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(food),
          leading: const Icon(Icons.restaurant, color: Color(0xFF00695C)),
        ),
      );

  Widget _row(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: TextStyle(color: Colors.grey[600])),
            Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      );

  String _getBMICategory(double bmi) {
    if (bmi < 18.5) return "Underweight";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Overweight";
    return "Obese";
  }
}

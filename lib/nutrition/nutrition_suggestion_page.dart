import 'package:flutter/material.dart';
import '../services/nutrition_service.dart';
import '../models/nutrition_model.dart';

class NutritionSuggestionPage extends StatefulWidget {
  final String goal;

  const NutritionSuggestionPage({super.key, required this.goal});

  @override
  State<NutritionSuggestionPage> createState() =>
      _NutritionSuggestionPageState();
}

class _NutritionSuggestionPageState extends State<NutritionSuggestionPage> {
  final NutritionService _service = NutritionService();

  List<NutritionItem> fruits = [];
  List<NutritionItem> dryFruits = [];
  WaterModel? water;

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadNutrition();
  }

  Future<void> loadNutrition() async {
    try {
      final data = await _service.getNutritionByGoal(widget.goal);

      setState(() {
        fruits = data['fruits'];
        dryFruits = data['dryFruits'];
        water = data['water'];
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Nutrition Plan (${widget.goal.toUpperCase()})"),
        backgroundColor: const Color(0xFF00695C),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Fruits",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...fruits.map((item) => _nutritionCard(item)),
                  const SizedBox(height: 20),
                  const Text("Dry Fruits",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...dryFruits.map((item) => _nutritionCard(item)),
                  const SizedBox(height: 20),
                  if (water != null) ...[
                    const Text("Water Intake",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Card(
                      child: ListTile(
                        leading:
                            const Icon(Icons.water_drop, color: Colors.blue),
                        title: Text(water!.quantity),
                        subtitle: Text("Timing: ${water!.timing}"),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }

  Widget _nutritionCard(NutritionItem item) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: item.image.isNotEmpty
            ? Image.network(item.image,
                width: 50, height: 50, fit: BoxFit.cover)
            : const Icon(Icons.food_bank),
        title: Text(item.name),
        subtitle: Text("Quantity: ${item.quantity}\nTime: ${item.timing}"),
      ),
    );
  }
}

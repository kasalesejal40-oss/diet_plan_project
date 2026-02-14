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
  bool isLoading = true;

  List<NutritionItem> fruits = [];
  List<NutritionItem> dryFruits = [];
  WaterModel? water;

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  Future<void> fetchData() async {
    final data = await _service.getNutritionByGoal(widget.goal);

    setState(() {
      fruits = data['fruits'];
      dryFruits = data['dryFruits'];
      water = data['water'];
      isLoading = false;
    });
  }

  Widget buildItemCard(NutritionItem item) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: Image.network(
          item.image,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(item.name),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Quantity: ${item.quantity}"),
            Text("Timing: ${item.timing}"),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Nutrition Plan (${widget.goal})"),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("🍎 Fruits",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ...fruits.map(buildItemCard),
                  const SizedBox(height: 20),
                  const Text("🥜 Dry Fruits",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ...dryFruits.map(buildItemCard),
                  const SizedBox(height: 20),
                  const Text("💧 Water Intake",
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Card(
                    child: ListTile(
                      title: Text("Quantity: ${water?.quantity}"),
                      subtitle: Text("Timing: ${water?.timing}"),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

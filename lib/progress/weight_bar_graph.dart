import 'package:flutter/material.dart';

class WeightBarGraph extends StatelessWidget {
  final List<double> weights;

  const WeightBarGraph({super.key, required this.weights});

  @override
  Widget build(BuildContext context) {
    if (weights.length < 2) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text("Add at least 2 weight entries"),
      );
    }

    final prev = weights[weights.length - 2];
    final curr = weights.last;

    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Weight Progress",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _bar("Previous", prev),
                const SizedBox(width: 12),
                _bar("Current", curr),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _bar(String label, double value) {
    return Expanded(
      child: Column(
        children: [
          Container(
            height: value * 2,
            color: Colors.teal,
          ),
          const SizedBox(height: 6),
          Text("$label\n$value kg", textAlign: TextAlign.center),
        ],
      ),
    );
  }
}

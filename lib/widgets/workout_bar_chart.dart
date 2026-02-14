import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class WorkoutBarChart extends StatelessWidget {
  final Map<String, bool> workouts;

  const WorkoutBarChart({super.key, required this.workouts});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: BarChart(
        BarChartData(
          barGroups: workouts.entries.map((e) {
            final index = workouts.keys.toList().indexOf(e.key);
            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: e.value ? 1 : 0,
                  width: 16,
                  color: Colors.teal,
                )
              ],
            );
          }).toList(),
          titlesData: FlTitlesData(
            leftTitles: const AxisTitles(
              sideTitles: SideTitles(showTitles: false),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (v, _) =>
                    Text(workouts.keys.elementAt(v.toInt()).substring(0, 3)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

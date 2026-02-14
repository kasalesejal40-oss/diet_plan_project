class WeightEntry {
  final double currentWeight;
  final double previousWeight;
  final DateTime date;

  WeightEntry({
    required this.currentWeight,
    required this.previousWeight,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'currentWeight': currentWeight,
      'previousWeight': previousWeight,
      'date': date.toIso8601String(),
    };
  }
}

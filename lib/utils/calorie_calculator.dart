double calculateCalories({
  required double weightKg,
  required String workoutType,
  required int minutes,
}) {
  final met = {
        'walking': 3.5,
        'yoga': 3.0,
        'cardio': 6.0,
        'strength': 5.0,
        'stretching': 2.5,
      }[workoutType.toLowerCase()] ??
      3.0;

  return met * weightKg * minutes / 60;
}

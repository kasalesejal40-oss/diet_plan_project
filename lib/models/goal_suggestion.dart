class GoalSuggestion {
  final List<String> fruits;
  final List<String> dryFruits;
  final String water;
  final Map<String, dynamic> timing;

  GoalSuggestion({
    required this.fruits,
    required this.dryFruits,
    required this.water,
    required this.timing,
  });

  factory GoalSuggestion.fromMap(Map<String, dynamic> map) {
    return GoalSuggestion(
      fruits: List<String>.from(map['fruits'] ?? []),
      dryFruits: List<String>.from(map['dryFruits'] ?? []),
      water: map['water'] ?? '',
      timing: Map<String, dynamic>.from(map['timing'] ?? {}),
    );
  }
}

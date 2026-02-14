class WorkoutModel {
  final String id;
  final String day;
  final String title;
  final bool completed;

  WorkoutModel({
    required this.id,
    required this.day,
    required this.title,
    required this.completed,
  });

  factory WorkoutModel.fromMap(String id, Map<String, dynamic> map) {
    return WorkoutModel(
      id: id,
      day: map['day'],
      title: map['title'],
      completed: map['completed'] ?? false,
    );
  }
}

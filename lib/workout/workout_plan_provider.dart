class WorkoutPlanProvider {
  static Map<String, String> getPlan(String goal) {
    switch (goal.toLowerCase()) {
      case "loss":
        return {
          "Monday": "30 min Cardio + 15 min Abs",
          "Tuesday": "HIIT Workout 25 min",
          "Wednesday": "Yoga + Stretching",
          "Thursday": "Full Body Cardio",
          "Friday": "Cycling 30 min",
          "Saturday": "Abs + Core",
          "Sunday": "Light Walk"
        };

      case "gain":
        return {
          "Monday": "Chest + Triceps",
          "Tuesday": "Back + Biceps",
          "Wednesday": "Leg Day",
          "Thursday": "Shoulders",
          "Friday": "Full Body Strength",
          "Saturday": "Core + Arms",
          "Sunday": "Rest"
        };

      default: // maintain
        return {
          "Monday": "Light Cardio",
          "Tuesday": "Upper Body",
          "Wednesday": "Yoga",
          "Thursday": "Lower Body",
          "Friday": "Core",
          "Saturday": "Outdoor Activity",
          "Sunday": "Rest"
        };
    }
  }
}

Map<String, List<String>> weeklyWorkoutPlan(String goal) {
  if (goal == 'Lose') {
    return {
      'Sunday': ['Jumping Jacks', 'Squats'],
      'Monday': ['Push Ups', 'Plank'],
      'Tuesday': ['Skipping'],
      'Wednesday': ['Burpees'],
      'Thursday': ['Lunges'],
      'Friday': ['Mountain Climbers'],
      'Saturday': ['Stretching'],
    };
  }

  if (goal == 'Gain') {
    return {
      'Sunday': ['Push Ups', 'Pull Ups'],
      'Monday': ['Squats', 'Lunges'],
      'Tuesday': ['Chest Workout'],
      'Wednesday': ['Leg Workout'],
      'Thursday': ['Shoulders'],
      'Friday': ['Arms'],
      'Saturday': ['Rest'],
    };
  }

  return {
    'Sunday': ['Walking'],
    'Monday': ['Yoga'],
    'Tuesday': ['Light Cardio'],
    'Wednesday': ['Core'],
    'Thursday': ['Stretching'],
    'Friday': ['Jogging'],
    'Saturday': ['Rest'],
  };
}

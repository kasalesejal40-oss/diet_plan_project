class Dish {
  final String dishName;
  final int calories;
  final double protein;
  final double carbs;
  final double fats;
  final double fiber;
  final int servingSize;
  final double matchScore;

  Dish({
    required this.dishName,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fats,
    required this.fiber,
    required this.servingSize,
    required this.matchScore,
  });

  factory Dish.fromJson(Map<String, dynamic> json) {
    return Dish(
      dishName: json['Dish_Name'],
      calories: json['Calories_kcal'],
      protein: json['Protein_g'].toDouble(),
      carbs: json['Carbs_g'].toDouble(),
      fats: json['Fats_g'].toDouble(),
      fiber: json['Fiber_g'].toDouble(),
      servingSize: json['Serving_Size'],
      matchScore: json['match_score'].toDouble(),
    );
  }
}

class DietRecommendation {
  final double bmi;
  final List<Dish> breakfast;
  final List<Dish> lunch;
  final List<Dish> dinner;

  DietRecommendation({
    required this.bmi,
    required this.breakfast,
    required this.lunch,
    required this.dinner,
  });

  factory DietRecommendation.fromJson(Map<String, dynamic> json) {
    return DietRecommendation(
      bmi: json['bmi'].toDouble(),
      breakfast: (json['recommendations']['Breakfast'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      lunch: (json['recommendations']['Lunch'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
      dinner: (json['recommendations']['Dinner'] as List)
          .map((dish) => Dish.fromJson(dish))
          .toList(),
    );
  }
}

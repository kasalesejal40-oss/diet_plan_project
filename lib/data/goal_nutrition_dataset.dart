class GoalNutritionDataset {
  static Map<String, dynamic> getData(String goal) {
    switch (goal) {
      case "Lose":
        return {
          "fruits": [
            {"name": "Apple", "quantity": "1 medium", "time": "Morning"},
            {"name": "Papaya", "quantity": "1 bowl", "time": "Evening"}
          ],
          "dryFruits": [
            {"name": "Almonds", "quantity": "5 pieces", "time": "Morning"},
            {"name": "Walnuts", "quantity": "2 pieces", "time": "Night"}
          ],
          "water": {
            "quantity": "2.5 - 3 Litres",
            "schedule": "1 glass every 2 hours"
          }
        };

      case "Gain":
        return {
          "fruits": [
            {"name": "Banana", "quantity": "2 large", "time": "Morning"},
            {"name": "Mango", "quantity": "1 medium", "time": "Afternoon"}
          ],
          "dryFruits": [
            {"name": "Cashews", "quantity": "8 pieces", "time": "Evening"},
            {"name": "Raisins", "quantity": "10 pieces", "time": "Night"}
          ],
          "water": {
            "quantity": "3 - 3.5 Litres",
            "schedule": "1 glass every 1.5 hours"
          }
        };

      default:
        return {
          "fruits": [
            {"name": "Orange", "quantity": "1 medium", "time": "Morning"},
            {"name": "Guava", "quantity": "1 medium", "time": "Evening"}
          ],
          "dryFruits": [
            {"name": "Almonds", "quantity": "6 pieces", "time": "Morning"},
            {"name": "Pistachio", "quantity": "6 pieces", "time": "Evening"}
          ],
          "water": {
            "quantity": "2.5 Litres",
            "schedule": "1 glass every 2 hours"
          }
        };
    }
  }
}

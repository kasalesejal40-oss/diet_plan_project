class NutritionItem {
  final String name;
  final String quantity;
  final String timing;
  final String image;

  NutritionItem({
    required this.name,
    required this.quantity,
    required this.timing,
    required this.image,
  });

  factory NutritionItem.fromMap(Map<String, dynamic> map) {
    return NutritionItem(
      name: map['name'] ?? '',
      quantity: map['quantity'] ?? '',
      timing: map['timing'] ?? '',
      image: map['image'] ?? '',
    );
  }
}

class WaterModel {
  final String quantity;
  final String timing;

  WaterModel({
    required this.quantity,
    required this.timing,
  });

  factory WaterModel.fromMap(Map<String, dynamic> map) {
    return WaterModel(
      quantity: map['quantity'] ?? '',
      timing: map['timing'] ?? '',
    );
  }
}

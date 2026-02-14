/*class UserProfile {
  final String uid;
  final String email;
  final int age;
  final double height;
  final double weight;
  final String gender;
  final String goal;
  final List<String> diseases;

  UserProfile({
    required this.uid,
    required this.email,
    required this.age,
    required this.height,
    required this.weight,
    required this.gender,
    required this.goal,
    required this.diseases,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'age': age,
      'height': height,
      'weight': weight,
      'gender': gender,
      'goal': goal,
      'diseases': diseases,
      'createdAt': DateTime.now(),
    };
  }

  factory UserProfile.fromMap(Map<String, dynamic> map) {
    List<String> parsedDiseases = [];

    final rawDiseases = map['diseases'];

    if (rawDiseases is List) {
      parsedDiseases = List<String>.from(rawDiseases);
    } else if (rawDiseases is String && rawDiseases.isNotEmpty) {
      parsedDiseases = rawDiseases.split(',').map((e) => e.trim()).toList();
    }

    return UserProfile(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      age: map['age'] ?? 0,
      height: (map['height'] as num?)?.toDouble() ?? 0,
      weight: (map['weight'] as num?)?.toDouble() ?? 0,
      gender: map['gender'] ?? '',
      goal: map['goal'] ?? '',
      diseases: parsedDiseases,
    );
  }
}
*/
/*
class UserProfile {
  final String uid;
  final String name;
  final String email;
  final int age;
  final double height;
  final double weight;
  final String gender;
  final String goal;
  final String dietType;
  final List<String> diseases;
  final double bmi;
  final String bmiCategory;

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    required this.age,
    required this.height,
    required this.weight,
    required this.gender,
    required this.goal,
    required this.dietType,
    required this.diseases,
    required this.bmi,
    required this.bmiCategory,
  });

  // ✅ Convert object → Firestore
  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "name": name,
      "email": email,
      "age": age,
      "height": height,
      "weight": weight,
      "gender": gender,
      "goal": goal,
      "dietType": dietType,
      "diseases": diseases,
      "bmi": bmi,
      "bmiCategory": bmiCategory,
      "createdAt": DateTime.now(),
    };
  }

  // ✅ Convert Firestore → object (THIS FIXES YOUR ERROR)
  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map["uid"] ?? "",
      name: map["name"] ?? "",
      email: map["email"] ?? "",
      age: map["age"] ?? 0,
      height: (map["height"] ?? 0).toDouble(),
      weight: (map["weight"] ?? 0).toDouble(),
      gender: map["gender"] ?? "",
      goal: map["goal"] ?? "",
      dietType: map["dietType"] ?? "",
      diseases: List<String>.from(map["diseases"] ?? []),
      bmi: (map["bmi"] ?? 0).toDouble(),
      bmiCategory: map["bmiCategory"] ?? "",
    );
  }
}
*/
class UserProfile {
  final String uid;
  final String name;
  final String email;

  final int age;
  final double height;
  final double weight;

  final String gender;
  final String goal;
  final String dietType;

  final List<String> diseases;

  final double bmi;
  final String bmiCategory;
  final String dietPreference;

  final List<Map<String, dynamic>> bmiHistory;

  UserProfile({
    required this.uid,
    required this.name,
    required this.email,
    required this.age,
    required this.height,
    required this.weight,
    required this.gender,
    required this.goal,
    required this.dietType,
    required this.diseases,
    required this.bmi,
    required this.bmiCategory,
    required this.bmiHistory,
    required this.dietPreference,
  });

  // 🔥 Convert to Map (Firestore)
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'age': age,
      'height': height,
      'weight': weight,
      'gender': gender,
      'goal': goal,
      'dietType': dietType,
      'diseases': diseases,
      'bmi': bmi,
      'bmiCategory': bmiCategory,
      'bmiHistory': bmiHistory,
      'dietPreference': dietPreference,
    };
  }

  // 🔥 Convert from Map
  factory UserProfile.fromMap(Map<String, dynamic> map) {
    return UserProfile(
      uid: map['uid'] ?? '',
      name: map['name'] ?? '',
      email: map['email'] ?? '',
      age: map['age'] ?? 0,
      height: (map['height'] ?? 0).toDouble(),
      weight: (map['weight'] ?? 0).toDouble(),
      gender: map['gender'] ?? '',
      goal: map['goal'] ?? '',
      dietType: map['dietType'] ?? '',
      diseases: List<String>.from(map['diseases'] ?? []),
      bmi: (map['bmi'] ?? 0).toDouble(),
      bmiCategory: map['bmiCategory'] ?? '',
      bmiHistory: List<Map<String, dynamic>>.from(map['bmiHistory'] ?? []),
      dietPreference: map['dietPreference'] ?? '',
    );
  }
}

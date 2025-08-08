class UserProfile {
  final String id;
  final String name;
  final int age;
  final double weight; // kg
  final double height; // cm
  final String gender;
  final double dailyWaterGoal; // ml
  final int dailyActivityGoal; // dakika

  UserProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
    required this.dailyWaterGoal,
    required this.dailyActivityGoal,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'weight': weight,
      'height': height,
      'gender': gender,
      'dailyWaterGoal': dailyWaterGoal,
      'dailyActivityGoal': dailyActivityGoal,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'],
      name: json['name'],
      age: json['age'],
      weight: json['weight'].toDouble(),
      height: json['height'].toDouble(),
      gender: json['gender'],
      dailyWaterGoal: json['dailyWaterGoal'].toDouble(),
      dailyActivityGoal: json['dailyActivityGoal'],
    );
  }

  UserProfile copyWith({
    String? id,
    String? name,
    int? age,
    double? weight,
    double? height,
    String? gender,
    double? dailyWaterGoal,
    int? dailyActivityGoal,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      gender: gender ?? this.gender,
      dailyWaterGoal: dailyWaterGoal ?? this.dailyWaterGoal,
      dailyActivityGoal: dailyActivityGoal ?? this.dailyActivityGoal,
    );
  }

  // BMI hesaplama
  double get bmi => weight / ((height / 100) * (height / 100));

  // Günlük su ihtiyacı hesaplama (basit formül)
  double get calculatedWaterGoal => weight * 30; // kg başına 30ml
}

import 'package:flutter/foundation.dart';
import '../models/water_entry.dart';
import '../models/activity_entry.dart';
import '../models/user_profile.dart';
import '../services/mock_data_service.dart';

class HealthProvider with ChangeNotifier {
  final MockDataService _mockDataService = MockDataService();

  UserProfile? _userProfile;
  List<WaterEntry> _waterEntries = [];
  List<ActivityEntry> _activityEntries = [];

  UserProfile? get userProfile => _userProfile;
  List<WaterEntry> get waterEntries => _waterEntries;
  List<ActivityEntry> get activityEntries => _activityEntries;

  // Bugünkü su tüketimi
  double get todayWaterConsumption {
    final today = DateTime.now();
    return _waterEntries
        .where((entry) => _isSameDay(entry.timestamp, today))
        .fold(0.0, (sum, entry) => sum + entry.amount);
  }

  // Bugünkü aktivite süresi
  int get todayActivityDuration {
    final today = DateTime.now();
    return _activityEntries
        .where((entry) => _isSameDay(entry.timestamp, today))
        .fold(0, (sum, entry) => sum + entry.duration);
  }

  // Bugünkü yakılan kalori
  int get todayCalories {
    final today = DateTime.now();
    return _activityEntries
        .where((entry) => _isSameDay(entry.timestamp, today))
        .fold(0, (sum, entry) => sum + (entry.calories ?? 0));
  }

  // Su hedefi tamamlanma yüzdesi
  double get waterGoalProgress {
    if (_userProfile == null) return 0.0;
    return (todayWaterConsumption / _userProfile!.dailyWaterGoal)
        .clamp(0.0, 1.0);
  }

  // Aktivite hedefi tamamlanma yüzdesi
  double get activityGoalProgress {
    if (_userProfile == null) return 0.0;
    return (todayActivityDuration / _userProfile!.dailyActivityGoal)
        .clamp(0.0, 1.0);
  }

  // Son 7 günün su tüketimi
  List<double> get weeklyWaterConsumption {
    List<double> weeklyData = [];
    final today = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dailyConsumption = _waterEntries
          .where((entry) => _isSameDay(entry.timestamp, date))
          .fold(0.0, (sum, entry) => sum + entry.amount);
      weeklyData.add(dailyConsumption);
    }

    return weeklyData;
  }

  // Son 7 günün aktivite süresi
  List<int> get weeklyActivityDuration {
    List<int> weeklyData = [];
    final today = DateTime.now();

    for (int i = 6; i >= 0; i--) {
      final date = today.subtract(Duration(days: i));
      final dailyDuration = _activityEntries
          .where((entry) => _isSameDay(entry.timestamp, date))
          .fold(0, (sum, entry) => sum + entry.duration);
      weeklyData.add(dailyDuration);
    }

    return weeklyData;
  }

  // Mock verileri yükle
  void loadMockData() {
    _userProfile = _mockDataService.mockUserProfile;
    _waterEntries = _mockDataService.mockWaterEntries;
    _activityEntries = _mockDataService.mockActivityEntries;
    notifyListeners();
  }

  // Su girişi ekle
  void addWaterEntry(double amount, {String? note}) {
    final entry = WaterEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      amount: amount,
      timestamp: DateTime.now(),
      note: note,
    );

    _waterEntries.add(entry);
    notifyListeners();
  }

  // Aktivite girişi ekle
  void addActivityEntry(ActivityType type, int duration, {String? note}) {
    final entry = ActivityEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      type: type,
      duration: duration,
      timestamp: DateTime.now(),
      note: note,
      calories: _calculateCalories(type, duration),
    );

    _activityEntries.add(entry);
    notifyListeners();
  }

  // Su girişi sil
  void removeWaterEntry(String id) {
    _waterEntries.removeWhere((entry) => entry.id == id);
    notifyListeners();
  }

  // Aktivite girişi sil
  void removeActivityEntry(String id) {
    _activityEntries.removeWhere((entry) => entry.id == id);
    notifyListeners();
  }

  // Kullanıcı profilini güncelle
  void updateUserProfile(UserProfile profile) {
    _userProfile = profile;
    notifyListeners();
  }

  // Yardımcı metodlar
  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }

  int _calculateCalories(ActivityType type, int duration) {
    // Basit kalori hesaplama (75kg kişi için)
    double caloriesPerMinute = 0;

    switch (type) {
      case ActivityType.walking:
        caloriesPerMinute = 4.0;
        break;
      case ActivityType.running:
        caloriesPerMinute = 10.0;
        break;
      case ActivityType.cycling:
        caloriesPerMinute = 8.0;
        break;
      case ActivityType.swimming:
        caloriesPerMinute = 9.0;
        break;
      case ActivityType.gym:
        caloriesPerMinute = 6.0;
        break;
      case ActivityType.yoga:
        caloriesPerMinute = 3.0;
        break;
      case ActivityType.other:
        caloriesPerMinute = 5.0;
        break;
    }

    return (caloriesPerMinute * duration).round();
  }
}

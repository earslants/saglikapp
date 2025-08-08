import 'dart:math';
import '../models/water_entry.dart';
import '../models/activity_entry.dart';
import '../models/user_profile.dart';

class MockDataService {
  static final MockDataService _instance = MockDataService._internal();
  factory MockDataService() => _instance;
  MockDataService._internal();

  // Mock kullanıcı profili
  UserProfile get mockUserProfile {
    return UserProfile(
      id: '1',
      name: 'Ahmet Yılmaz',
      age: 28,
      weight: 75.0,
      height: 175.0,
      gender: 'Erkek',
      dailyWaterGoal: 2250.0, // 75kg * 30ml
      dailyActivityGoal: 30, // 30 dakika
    );
  }

  // Mock su girişleri
  List<WaterEntry> get mockWaterEntries {
    final now = DateTime.now();
    final random = Random();

    List<WaterEntry> entries = [];

    // Bugün için rastgele su girişleri
    for (int i = 0; i < 8; i++) {
      final hour = 6 + (i * 2); // 6:00'dan 20:00'a kadar
      final minute = random.nextInt(60);
      final timestamp = DateTime(now.year, now.month, now.day, hour, minute);

      final amounts = [200.0, 250.0, 300.0, 350.0]; // ml
      final amount = amounts[random.nextInt(amounts.length)];

      entries.add(WaterEntry(
        id: 'water_${i + 1}',
        amount: amount,
        timestamp: timestamp,
        note: _getRandomWaterNote(),
      ));
    }

    // Son 7 gün için geçmiş veriler
    for (int day = 1; day <= 7; day++) {
      final date = now.subtract(Duration(days: day));
      final dailyEntries = random.nextInt(6) + 4; // 4-10 arası giriş

      for (int i = 0; i < dailyEntries; i++) {
        final hour = 6 + random.nextInt(14); // 6:00-20:00 arası
        final minute = random.nextInt(60);
        final timestamp =
            DateTime(date.year, date.month, date.day, hour, minute);

        final amounts = [200.0, 250.0, 300.0, 350.0];
        final amount = amounts[random.nextInt(amounts.length)];

        entries.add(WaterEntry(
          id: 'water_${day}_${i + 1}',
          amount: amount,
          timestamp: timestamp,
        ));
      }
    }

    return entries;
  }

  // Mock aktivite girişleri
  List<ActivityEntry> get mockActivityEntries {
    final now = DateTime.now();
    final random = Random();

    List<ActivityEntry> entries = [];

    // Bugün için aktiviteler
    final todayActivities = [
      ActivityEntry(
        id: 'activity_1',
        type: ActivityType.walking,
        duration: 45,
        timestamp: DateTime(now.year, now.month, now.day, 7, 30),
        calories: 180,
        note: 'Sabah yürüyüşü',
      ),
      ActivityEntry(
        id: 'activity_2',
        type: ActivityType.gym,
        duration: 60,
        timestamp: DateTime(now.year, now.month, now.day, 18, 0),
        calories: 400,
        note: 'Ağırlık antrenmanı',
      ),
    ];
    entries.addAll(todayActivities);

    // Son 7 gün için geçmiş aktiviteler
    for (int day = 1; day <= 7; day++) {
      final date = now.subtract(Duration(days: day));
      final dailyActivities = random.nextInt(3) + 1; // 1-3 arası aktivite

      for (int i = 0; i < dailyActivities; i++) {
        final activityTypes = ActivityType.values;
        final type = activityTypes[random.nextInt(activityTypes.length)];
        final duration = 20 + random.nextInt(60); // 20-80 dakika
        final hour = 6 + random.nextInt(14);
        final minute = random.nextInt(60);
        final timestamp =
            DateTime(date.year, date.month, date.day, hour, minute);

        entries.add(ActivityEntry(
          id: 'activity_${day}_${i + 1}',
          type: type,
          duration: duration,
          timestamp: timestamp,
          calories: _calculateCalories(type, duration),
          note: _getRandomActivityNote(type),
        ));
      }
    }

    return entries;
  }

  String _getRandomWaterNote() {
    final notes = [
      'Sabah suyu',
      'Kahvaltı sonrası',
      'Öğle yemeği öncesi',
      'Öğle yemeği sonrası',
      'Ara öğün',
      'Akşam yemeği öncesi',
      'Akşam yemeği sonrası',
      'Yatmadan önce',
    ];
    return notes[Random().nextInt(notes.length)];
  }

  String _getRandomActivityNote(ActivityType type) {
    switch (type) {
      case ActivityType.walking:
        return 'Yürüyüş';
      case ActivityType.running:
        return 'Koşu';
      case ActivityType.cycling:
        return 'Bisiklet';
      case ActivityType.swimming:
        return 'Yüzme';
      case ActivityType.gym:
        return 'Spor salonu';
      case ActivityType.yoga:
        return 'Yoga';
      case ActivityType.other:
        return 'Diğer aktivite';
    }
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

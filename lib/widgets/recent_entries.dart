import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/health_provider.dart';
import '../theme/app_theme.dart';
import '../models/water_entry.dart';
import '../models/activity_entry.dart';

class RecentEntries extends StatelessWidget {
  const RecentEntries({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HealthProvider>(
      builder: (context, healthProvider, child) {
        final today = DateTime.now();
        final todayWaterEntries = healthProvider.waterEntries
            .where((entry) => _isSameDay(entry.timestamp, today))
            .toList()
          ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

        final todayActivityEntries = healthProvider.activityEntries
            .where((entry) => _isSameDay(entry.timestamp, today))
            .toList()
          ..sort((a, b) => b.timestamp.compareTo(a.timestamp));

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bugünkü Girişler',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            const SizedBox(height: 16),

            // Su girişleri
            if (todayWaterEntries.isNotEmpty) ...[
              _buildSectionTitle('Su Tüketimi'),
              const SizedBox(height: 8),
              ...todayWaterEntries
                  .take(3)
                  .map((entry) => _buildWaterEntry(entry)),
              const SizedBox(height: 16),
            ],

            // Aktivite girişleri
            if (todayActivityEntries.isNotEmpty) ...[
              _buildSectionTitle('Aktiviteler'),
              const SizedBox(height: 8),
              ...todayActivityEntries
                  .take(3)
                  .map((entry) => _buildActivityEntry(entry)),
            ],

            // Boş durum
            if (todayWaterEntries.isEmpty && todayActivityEntries.isEmpty) ...[
              Container(
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Icon(
                      Icons.water_drop_outlined,
                      size: 48,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Henüz giriş yapmadınız',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'İlk su girişinizi yapmak için + butonuna tıklayın',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
          ],
        );
      },
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppTheme.textPrimaryColor,
      ),
    );
  }

  Widget _buildWaterEntry(WaterEntry entry) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.waterBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.water_drop,
            color: AppTheme.waterBlue,
            size: 20,
          ),
        ),
        title: Text(
          '${entry.amount.toInt()} ml',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimaryColor,
          ),
        ),
        subtitle: Text(
          entry.note ?? 'Su tüketimi',
          style: const TextStyle(
            color: AppTheme.textSecondaryColor,
          ),
        ),
        trailing: Text(
          DateFormat('HH:mm').format(entry.timestamp),
          style: const TextStyle(
            color: AppTheme.textSecondaryColor,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildActivityEntry(ActivityEntry entry) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.activityGreen.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            _getActivityIcon(entry.type),
            color: AppTheme.activityGreen,
            size: 20,
          ),
        ),
        title: Text(
          '${entry.duration} dakika',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimaryColor,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              _getActivityName(entry.type),
              style: const TextStyle(
                color: AppTheme.textSecondaryColor,
              ),
            ),
            if (entry.calories != null)
              Text(
                '${entry.calories} kcal',
                style: const TextStyle(
                  color: AppTheme.warningColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
          ],
        ),
        trailing: Text(
          DateFormat('HH:mm').format(entry.timestamp),
          style: const TextStyle(
            color: AppTheme.textSecondaryColor,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  IconData _getActivityIcon(ActivityType type) {
    switch (type) {
      case ActivityType.walking:
        return Icons.directions_walk;
      case ActivityType.running:
        return Icons.directions_run;
      case ActivityType.cycling:
        return Icons.directions_bike;
      case ActivityType.swimming:
        return Icons.pool;
      case ActivityType.gym:
        return Icons.fitness_center;
      case ActivityType.yoga:
        return Icons.self_improvement;
      case ActivityType.other:
        return Icons.sports;
    }
  }

  String _getActivityName(ActivityType type) {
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
        return 'Spor Salonu';
      case ActivityType.yoga:
        return 'Yoga';
      case ActivityType.other:
        return 'Diğer';
    }
  }

  bool _isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year &&
        date1.month == date2.month &&
        date1.day == date2.day;
  }
}

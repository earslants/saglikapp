import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/health_provider.dart';
import '../models/activity_entry.dart';
import '../theme/app_theme.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  ActivityType selectedType = ActivityType.walking;
  int duration = 30;
  final TextEditingController noteController = TextEditingController();

  @override
  void dispose() {
    noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text(
          'Aktivite Ekle',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
        backgroundColor: AppTheme.activityGreen,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Aktivite türü seçimi
            const Text(
              'Aktivite Türü',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            const SizedBox(height: 16),
            _buildActivityTypeGrid(),

            const SizedBox(height: 32),

            // Süre seçimi
            const Text(
              'Süre (Dakika)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            const SizedBox(height: 16),
            _buildDurationSelector(),

            const SizedBox(height: 32),

            // Not ekleme
            const Text(
              'Not (İsteğe bağlı)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimaryColor,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: noteController,
              decoration: InputDecoration(
                hintText: 'Aktivite hakkında not ekleyin...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppTheme.primaryColor),
                ),
              ),
              maxLines: 3,
            ),

            const SizedBox(height: 32),

            // Önizleme kartı
            _buildPreviewCard(),

            const SizedBox(height: 32),

            // Kaydet butonu
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _saveActivity,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.activityGreen,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Aktiviteyi Kaydet',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTypeGrid() {
    final activityTypes = [
      {
        'type': ActivityType.walking,
        'name': 'Yürüyüş',
        'icon': Icons.directions_walk
      },
      {
        'type': ActivityType.running,
        'name': 'Koşu',
        'icon': Icons.directions_run
      },
      {
        'type': ActivityType.cycling,
        'name': 'Bisiklet',
        'icon': Icons.directions_bike
      },
      {'type': ActivityType.swimming, 'name': 'Yüzme', 'icon': Icons.pool},
      {
        'type': ActivityType.gym,
        'name': 'Spor Salonu',
        'icon': Icons.fitness_center
      },
      {
        'type': ActivityType.yoga,
        'name': 'Yoga',
        'icon': Icons.self_improvement
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.2,
      ),
      itemCount: activityTypes.length,
      itemBuilder: (context, index) {
        final activity = activityTypes[index];
        final isSelected = selectedType == activity['type'];

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedType = activity['type'] as ActivityType;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              color:
                  isSelected ? AppTheme.activityGreen : AppTheme.surfaceColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color:
                    isSelected ? AppTheme.activityGreen : AppTheme.dividerColor,
                width: 2,
              ),
              boxShadow: AppTheme.cardShadow,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  activity['icon'] as IconData,
                  size: 32,
                  color:
                      isSelected ? Colors.white : AppTheme.textSecondaryColor,
                ),
                const SizedBox(height: 8),
                Text(
                  activity['name'] as String,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color:
                        isSelected ? Colors.white : AppTheme.textPrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDurationSelector() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppTheme.cardShadow,
      ),
      child: Column(
        children: [
          Text(
            '$duration dakika',
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppTheme.activityGreen,
            ),
          ),
          const SizedBox(height: 16),
          Slider(
            value: duration.toDouble(),
            min: 5,
            max: 180,
            divisions: 35,
            activeColor: AppTheme.activityGreen,
            inactiveColor: AppTheme.dividerColor,
            onChanged: (value) {
              setState(() {
                duration = value.round();
              });
            },
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text('5 dk'),
              Text('180 dk'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPreviewCard() {
    final calories = _calculateCalories(selectedType, duration);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppTheme.activityGradient,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Önizleme',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Icon(
                _getActivityIcon(selectedType),
                color: Colors.white,
                size: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _getActivityName(selectedType),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      '$duration dakika',
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$calories',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    'kcal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _saveActivity() {
    context.read<HealthProvider>().addActivityEntry(
          selectedType,
          duration,
          note: noteController.text.isNotEmpty ? noteController.text : null,
        );

    Navigator.of(context).pop();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_getActivityName(selectedType)} aktivitesi eklendi!'),
        backgroundColor: AppTheme.successColor,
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

  int _calculateCalories(ActivityType type, int duration) {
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/health_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/water_progress_card.dart';
import '../widgets/activity_progress_card.dart';
import '../widgets/stats_card.dart';
import '../widgets/quick_actions.dart';
import '../widgets/recent_entries.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    // Mock verileri yükle
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HealthProvider>().loadMockData();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: Consumer<HealthProvider>(
          builder: (context, healthProvider, child) {
            final userProfile = healthProvider.userProfile;

            if (userProfile == null) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            return CustomScrollView(
              slivers: [
                // Modern App Bar
                SliverAppBar(
                  expandedHeight: 140,
                  floating: false,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF667eea),
                            Color(0xFF764ba2),
                          ],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Merhaba, ${userProfile.name.split(' ').first}',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Bugün nasıl hissediyorsun?',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.8),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: IconButton(
                                      icon: const Icon(
                                        Icons.person_outline,
                                        color: Colors.white,
                                      ),
                                      onPressed: () {
                                        // Profil sayfasına git
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 20),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.water_drop,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${healthProvider.todayWaterConsumption.toInt()}ml',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.fitness_center,
                                          color: Colors.white,
                                          size: 16,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          '${healthProvider.todayActivityDuration}dk',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                // İçerik
                SliverPadding(
                  padding: const EdgeInsets.all(16),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Su ve Aktivite Progress Kartları
                      Row(
                        children: [
                          Expanded(
                            child: WaterProgressCard(
                              currentAmount:
                                  healthProvider.todayWaterConsumption,
                              goalAmount: userProfile.dailyWaterGoal,
                              progress: healthProvider.waterGoalProgress,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ActivityProgressCard(
                              currentDuration:
                                  healthProvider.todayActivityDuration,
                              goalDuration: userProfile.dailyActivityGoal,
                              progress: healthProvider.activityGoalProgress,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // İstatistikler
                      Row(
                        children: [
                          Expanded(
                            child: StatsCard(
                              title: 'Bugünkü Kalori',
                              value: '${healthProvider.todayCalories}',
                              unit: 'kcal',
                              icon: Icons.local_fire_department,
                              color: AppTheme.warningColor,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: StatsCard(
                              title: 'BMI',
                              value: userProfile.bmi.toStringAsFixed(1),
                              unit: 'kg/m²',
                              icon: Icons.monitor_weight,
                              color: AppTheme.infoColor,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Hızlı Eylemler
                      const QuickActions(),

                      const SizedBox(height: 24),

                      // Son Girişler
                      const RecentEntries(),

                      const SizedBox(height: 24),

                      // Su ekleme butonu
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            _showAddWaterDialog(context);
                          },
                          icon: const Icon(Icons.water_drop),
                          label: const Text('Su Ekle'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppTheme.waterBlue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                          height: 100), // Bottom navigation için boşluk
                    ]),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _showAddWaterDialog(BuildContext context) {
    double selectedAmount = 250.0;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Su Miktarı Ekle'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Ne kadar su içtiniz?'),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildWaterAmountButton(
                        context,
                        amount: 200.0,
                        selectedAmount: selectedAmount,
                        onTap: () => setState(() => selectedAmount = 200.0),
                      ),
                      _buildWaterAmountButton(
                        context,
                        amount: 250.0,
                        selectedAmount: selectedAmount,
                        onTap: () => setState(() => selectedAmount = 250.0),
                      ),
                      _buildWaterAmountButton(
                        context,
                        amount: 300.0,
                        selectedAmount: selectedAmount,
                        onTap: () => setState(() => selectedAmount = 300.0),
                      ),
                      _buildWaterAmountButton(
                        context,
                        amount: 350.0,
                        selectedAmount: selectedAmount,
                        onTap: () => setState(() => selectedAmount = 350.0),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${selectedAmount.toInt()} ml',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppTheme.waterBlue,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('İptal'),
                ),
                ElevatedButton(
                  onPressed: () {
                    context
                        .read<HealthProvider>()
                        .addWaterEntry(selectedAmount);
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('${selectedAmount.toInt()} ml su eklendi!'),
                        backgroundColor: AppTheme.successColor,
                      ),
                    );
                  },
                  child: const Text('Ekle'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildWaterAmountButton(
    BuildContext context, {
    required double amount,
    required double selectedAmount,
    required VoidCallback onTap,
  }) {
    final isSelected = amount == selectedAmount;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.waterBlue : Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: AppTheme.waterBlue, width: 2)
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.water_drop,
              color: isSelected ? Colors.white : Colors.grey[600],
              size: 24,
            ),
            Text(
              '${amount.toInt()}',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

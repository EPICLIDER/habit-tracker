import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/habit_provider.dart';
import '../widgets/circular_progress.dart';

class WaterTrackerScreen extends StatelessWidget {
  const WaterTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Water Drinking'),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
        ),
      ),
      body: Consumer<HabitProvider>(
        builder: (context, provider, child) {
          final habit = provider.habits.firstWhere((h) => h.name == 'Drinking water');
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 40),
                CircularProgress(
                  progress: habit.getProgress(provider.selectedDate),
                  size: 220,
                  strokeWidth: 16,
                  color: AppColors.primary,
                  centerWidget: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.water_drop, size: 40, color: AppColors.primary),
                      const SizedBox(height: 8),
                      Text(
                        '${habit.currentValues[provider.selectedDate.toString().substring(0, 10)] ?? 0} / ${habit.targetValue.toInt()}',
                        style: GoogleFonts.poppins(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        'Glasses',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 60),
                _buildGoalCard(habit),
                const SizedBox(height: 60),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildActionButton(Icons.remove, () => provider.decrementHabitValue(habit.id)),
                    const SizedBox(width: 40),
                    _buildActionButton(Icons.add, () => provider.incrementHabitValue(habit.id)),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalCard(habit) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary.withAlpha(20),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Today Target',
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
              ),
              const SizedBox(height: 4),
              Text(
                '8L water intake',
                style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
              ),
            ],
          ),
          const Icon(Icons.info_outline, color: AppColors.primary),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withAlpha(30),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, size: 30, color: AppColors.primary),
      ),
    );
  }
}

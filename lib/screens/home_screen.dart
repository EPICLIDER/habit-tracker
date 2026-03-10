import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/habit_provider.dart';
import '../widgets/date_picker_row.dart';
import '../widgets/habit_card.dart';
import '../widgets/side_menu.dart';
import '../models/habit.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const SideMenu(),
      appBar: AppBar(
        title: const Text('Homepage'),
        actions: [
          Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.monetization_on, color: Colors.orangeAccent, size: 18),
                  const SizedBox(width: 4),
                  Consumer<HabitProvider>(
                    builder: (context, provider, _) => Text(
                      '${provider.coins}',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pushNamed(context, '/notifications'),
            icon: const Icon(Icons.notifications_none),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Consumer<HabitProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                DatePickerRow(
                  selectedDate: provider.selectedDate,
                  onDateSelected: (date) => provider.selectDate(date),
                ),
                const SizedBox(height: 24),
                
                // Habits Section
                _buildSectionHeader('HABITS', () {}),
                const SizedBox(height: 16),
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: provider.habits.length,
                  itemBuilder: (context, index) {
                    final habit = provider.habits[index];
                    return HabitCard(
                      name: habit.name,
                      icon: habit.icon,
                      progress: habit.getProgress(provider.selectedDate),
                      progressText: '${habit.currentValues[provider.selectedDate.toString().substring(0, 10)] ?? 0}/${habit.targetValue} ${habit.unit}',
                      color: habit.color,
                      isCompleted: habit.isCompletedOn(provider.selectedDate),
                      onTap: () {
                        if (habit.name == 'Drinking water') {
                          Navigator.pushNamed(context, '/water_detail');
                        }
                      },
                      onComplete: () => provider.toggleHabitCompletion(habit.id),
                    );
                  },
                ),

                const SizedBox(height: 24),
                // Daily Tasks Section
                _buildSectionHeader('DAILY TASKS', () {}),
                const SizedBox(height: 16),
                if (provider.tasksForSelectedDate.isEmpty)
                  _buildEmptyState('No tasks for this day.')
                else
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: provider.tasksForSelectedDate.map((task) {
                        return _buildTaskCard(task, provider);
                      }).toList(),
                    ),
                  ),
                const SizedBox(height: 100), // Space for FAB
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add-task'),
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildSectionHeader(String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(24),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Text(
            message,
            style: GoogleFonts.poppins(
              color: AppColors.textLight,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTaskCard(TodoTask task, HabitProvider provider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Checkbox(
            value: task.isCompleted,
            activeColor: AppColors.primary,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
            onChanged: (value) => provider.toggleTaskCompletion(task.id),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              task.name,
              style: GoogleFonts.poppins(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: task.isCompleted ? AppColors.textLight : AppColors.textPrimary,
                decoration: task.isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 20),
            onPressed: () => provider.removeTask(task.id),
          ),
        ],
      ),
    );
  }
}

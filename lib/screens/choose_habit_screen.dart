import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';

class ChooseHabitScreen extends StatefulWidget {
  const ChooseHabitScreen({super.key});

  @override
  State<ChooseHabitScreen> createState() => _ChooseHabitScreenState();
}

class _ChooseHabitScreenState extends State<ChooseHabitScreen> {
  int _selectedIndex = -1;

  final List<Map<String, dynamic>> _habits = [
    {'name': 'Drinking water', 'icon': Icons.water_drop},
    {'name': 'Morning Walk', 'icon': Icons.directions_walk},
    {'name': 'Morning Yoga', 'icon': Icons.self_improvement},
    {'name': 'Cycling', 'icon': Icons.directions_bike},
    {'name': 'Meditation', 'icon': Icons.spa},
    {'name': 'Reading', 'icon': Icons.book},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 60),
              Text(
                'Choose your first habit',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              Expanded(
                child: GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: _habits.length,
                  itemBuilder: (context, index) {
                    final isSelected = _selectedIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedIndex = index),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white.withAlpha(50) : Colors.white.withAlpha(20),
                          borderRadius: BorderRadius.circular(16),
                          border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(_habits[index]['icon'], size: 48, color: Colors.white),
                            const SizedBox(height: 12),
                            Text(
                              _habits[index]['name'],
                              textAlign: TextAlign.center,
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              CustomButton(
                text: 'NEXT',
                backgroundColor: Colors.white,
                textColor: AppColors.primary,
                onPressed: _selectedIndex == -1
                    ? () {}
                    : () => Navigator.pushNamed(context, '/set_goals'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

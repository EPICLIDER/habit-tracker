import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';

class SetGoalsScreen extends StatefulWidget {
  const SetGoalsScreen({super.key});

  @override
  State<SetGoalsScreen> createState() => _SetGoalsScreenState();
}

class _SetGoalsScreenState extends State<SetGoalsScreen> {
  int _glasses = 8;
  String _frequency = 'Daily';
  final List<String> _days = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];
  final Set<int> _selectedDays = {0, 1, 2, 3, 4, 5, 6};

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
                'SET YOUR GOALS',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 40),
              // Glass selection UI
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(20),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Column(
                  children: [
                    Image.asset('assets/images/water_glass.png', height: 100, errorBuilder: (c, e, s) => const Icon(Icons.water_drop, size: 100, color: Colors.white)),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildCounterButton(Icons.remove, () => setState(() => _glasses = _glasses > 1 ? _glasses - 1 : 1)),
                        const SizedBox(width: 20),
                        Text(
                          '$_glasses Glasses',
                          style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                        ),
                        const SizedBox(width: 20),
                        _buildCounterButton(Icons.add, () => setState(() => _glasses++)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              // Frequency Selection
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: ['Daily', 'Weekly', 'Monthly'].map((f) {
                  final isSelected = _frequency == f;
                  return GestureDetector(
                    onTap: () => setState(() => _frequency = f),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.white.withAlpha(50),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        f,
                        style: GoogleFonts.poppins(
                          color: isSelected ? AppColors.primary : Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 30),
              // Days Selection
              Text(
                'Repeat everyday',
                style: GoogleFonts.poppins(color: Colors.white.withAlpha(200), fontSize: 14),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(_days.length, (index) {
                  final isSelected = _selectedDays.contains(index);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (_selectedDays.contains(index)) {
                          _selectedDays.remove(index);
                        } else {
                          _selectedDays.add(index);
                        }
                      });
                    },
                    child: CircleAvatar(
                      radius: 20,
                      backgroundColor: isSelected ? Colors.white : Colors.white.withAlpha(50),
                      child: Text(
                        _days[index],
                        style: GoogleFonts.poppins(
                          color: isSelected ? AppColors.primary : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const Spacer(),
              CustomButton(
                text: 'CONTINUE',
                backgroundColor: Colors.white,
                textColor: AppColors.primary,
                onPressed: () => Navigator.pushReplacementNamed(context, '/dashboard'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCounterButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(50),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.white),
      ),
    );
  }
}

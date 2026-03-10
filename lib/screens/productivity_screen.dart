import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';

class ProductivityScreen extends StatefulWidget {
  const ProductivityScreen({super.key});

  @override
  State<ProductivityScreen> createState() => _ProductivityScreenState();
}

class _ProductivityScreenState extends State<ProductivityScreen> {
  int _selectedIndex = -1;

  final List<String> _options = [
    'I want to build good habits',
    'I want to be organized',
    'Not ready to answer',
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
                'What do you hope to\nachieve with Main Habit?',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  height: 1.3,
                ),
              ),
              const SizedBox(height: 60),
              ...List.generate(_options.length, (index) {
                final isSelected = _selectedIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 20),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.white.withAlpha(50) : Colors.white.withAlpha(20),
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected ? Border.all(color: Colors.white, width: 2) : null,
                    ),
                    child: Text(
                      _options[index],
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                  ),
                );
              }),
              const Spacer(),
              CustomButton(
                text: 'NEXT',
                backgroundColor: Colors.white,
                textColor: AppColors.primary,
                onPressed: _selectedIndex == -1
                    ? () {}
                    : () => Navigator.pushNamed(context, '/choose_habit'),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../widgets/custom_button.dart';
import '../providers/habit_provider.dart';

class MorningSelectionScreen extends StatefulWidget {
  const MorningSelectionScreen({super.key});

  @override
  State<MorningSelectionScreen> createState() => _MorningSelectionScreenState();
}

class _MorningSelectionScreenState extends State<MorningSelectionScreen> {
  int _selectedHour = 6;
  int _selectedMinute = 30;
  String _selectedPeriod = 'AM';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),
            Text(
              'What time do you\nusually wake up?',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 24,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                height: 1.3,
              ),
            ),
            const Spacer(),
            // Time Picker Wheel UI (Simplified version)
            SizedBox(
              height: 250,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildWheel(
                    items: List.generate(12, (index) => (index + 1).toString().padLeft(2, '0')),
                    selectedIndex: _selectedHour - 1,
                    onChanged: (index) => setState(() => _selectedHour = index + 1),
                  ),
                  const Text(':', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                  _buildWheel(
                    items: List.generate(60, (index) => index.toString().padLeft(2, '0')),
                    selectedIndex: _selectedMinute,
                    onChanged: (index) => setState(() => _selectedMinute = index),
                  ),
                  _buildWheel(
                    items: ['AM', 'PM'],
                    selectedIndex: _selectedPeriod == 'AM' ? 0 : 1,
                    onChanged: (index) => setState(() => _selectedPeriod = index == 0 ? 'AM' : 'PM'),
                  ),
                ],
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: CustomButton(
                text: 'NEXT',
                backgroundColor: Colors.white,
                textColor: AppColors.primary,
                onPressed: () {
                  final provider = Provider.of<HabitProvider>(context, listen: false);
                  provider.setWakeUpTime(TimeOfDay(
                    hour: _selectedPeriod == 'PM' && _selectedHour != 12 ? _selectedHour + 12 : (_selectedPeriod == 'AM' && _selectedHour == 12 ? 0 : _selectedHour),
                    minute: _selectedMinute,
                  ));
                  Navigator.pushNamed(context, '/night_selection');
                },
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildWheel({required List<String> items, required int selectedIndex, required Function(int) onChanged}) {
    return SizedBox(
      width: 70,
      child: ListWheelScrollView.useDelegate(
        itemExtent: 50,
        perspective: 0.005,
        diameterRatio: 1.2,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: onChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          childCount: items.length,
          builder: (context, index) {
            final isSelected = index == selectedIndex;
            return Center(
              child: Text(
                items[index],
                style: GoogleFonts.poppins(
                  fontSize: isSelected ? 30 : 20,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                  color: isSelected ? Colors.white : Colors.white.withAlpha(100),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

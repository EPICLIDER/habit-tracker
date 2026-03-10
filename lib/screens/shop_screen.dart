import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/habit_provider.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final habitProvider = Provider.of<HabitProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Routine Shop'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                const Icon(Icons.monetization_on, color: Colors.orangeAccent, size: 20),
                const SizedBox(width: 4),
                Text(
                  '${habitProvider.coins}',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildShopItem(
            context,
            'Ideal Sports Routine',
            'Full body workout, hydration, and stretching.',
            150,
            Icons.fitness_center,
          ),
          _buildShopItem(
            context,
            'Morning Productivity',
            'Meditation, deep work, and healthy breakfast.',
            100,
            Icons.lightbulb_outline,
          ),
          _buildShopItem(
            context,
            'Relaxing Evening',
            'Reading, screen-detox, and early sleep.',
            80,
            Icons.nightlight_round,
          ),
          _buildShopItem(
            context,
            'Healthy Eating Guide',
            'Meal prep, fruit intake, and low sugar diet.',
            120,
            Icons.restaurant,
          ),
        ],
      ),
    );
  }

  Widget _buildShopItem(BuildContext context, String title, String description, int price, IconData icon) {
    final habitProvider = Provider.of<HabitProvider>(context, listen: false);
    bool canAfford = habitProvider.coins >= price;

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: AppColors.primary, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  description,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: canAfford ? () {
              habitProvider.spendCoins(price);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Purchased $title!')),
              );
            } : null,
            style: ElevatedButton.styleFrom(
              backgroundColor: canAfford ? AppColors.primary : AppColors.divider,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.monetization_on, size: 14),
                const SizedBox(width: 4),
                Text('$price'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

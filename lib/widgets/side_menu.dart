import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/habit_provider.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HabitProvider>(context);

    return Drawer(
      child: Column(
        children: [
          _buildHeader(provider),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildMenuItem(context, 'Homepage', Icons.home_outlined, '/dashboard', isSelected: true),
                _buildMenuItem(context, 'My Profile', Icons.person_outline, '/profile'),
                _buildMenuItem(context, 'Routine Shop', Icons.shopping_bag_outlined, '/shop'),
                _buildMenuItem(context, 'Your stats', Icons.bar_chart_outlined, '/stats'),
                _buildMenuItem(context, 'Challenges', Icons.emoji_events_outlined, '/challenges'),
                _buildMenuItem(context, 'Settings', Icons.settings_outlined, '/settings'),
                const Divider(indent: 20, endIndent: 20),
                _buildMenuItem(context, 'Notifications', Icons.notifications_none_outlined, '/notifications'),
                _buildMenuItem(context, 'Support', Icons.help_outline, ''),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ListTile(
              leading: const Icon(Icons.logout, color: AppColors.error),
              title: Text(
                'Log out',
                style: GoogleFonts.poppins(color: AppColors.error, fontWeight: FontWeight.w600),
              ),
              onTap: () => Navigator.pushReplacementNamed(context, '/signin'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(HabitProvider provider) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
      decoration: const BoxDecoration(
        color: AppColors.primary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=11'),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'John Doe',
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  Text(
                    'Current streak: ${provider.currentStreak} Day',
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.white.withAlpha(200)),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.monetization_on, color: Colors.orangeAccent, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        '${provider.coins} Coins',
                        style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, String route, {bool isSelected = false}) {
    return ListTile(
      leading: Icon(icon, color: isSelected ? AppColors.primary : AppColors.textSecondary),
      title: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          color: isSelected ? AppColors.primary : AppColors.textPrimary,
        ),
      ),
      onTap: () {
        Navigator.pop(context);
        if (route.isNotEmpty) Navigator.pushNamed(context, route);
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }
}

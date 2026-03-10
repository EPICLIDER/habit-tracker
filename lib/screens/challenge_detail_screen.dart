import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/habit_provider.dart';
import '../widgets/custom_button.dart';
import '../models/habit.dart';

class ChallengeDetailScreen extends StatelessWidget {
  const ChallengeDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final challenge = ModalRoute.of(context)!.settings.arguments as Challenge;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            leading: IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                color: AppColors.primary.withAlpha(40),
                child: const Icon(Icons.emoji_events, size: 100, color: AppColors.primary),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    challenge.title,
                    style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildInfoPiece('Duration', '${challenge.durationDays} Days'),
                      const SizedBox(width: 40),
                      _buildInfoPiece('Participants', '${challenge.participants}'),
                    ],
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'About Challenge',
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    challenge.description,
                    style: GoogleFonts.poppins(fontSize: 15, height: 1.6, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Key Rules',
                    style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildRule('Log your progress daily'),
                  _buildRule('Don\'t break your streak'),
                  _buildRule('Engage with the community'),
                  const SizedBox(height: 48),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(24),
        child: Consumer<HabitProvider>(
          builder: (context, provider, child) {
            final isJoined = provider.challenges.firstWhere((c) => c.id == challenge.id).isJoined;
            return CustomButton(
              text: isJoined ? 'LEAVE CHALLENGE' : 'JOIN CHALLENGE',
              backgroundColor: isJoined ? Colors.grey[200] : AppColors.primary,
              textColor: isJoined ? Colors.grey[600] : Colors.white,
              onPressed: () => provider.joinChallenge(challenge.id),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfoPiece(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
        Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.primary)),
      ],
    );
  }

  Widget _buildRule(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const Icon(Icons.check_circle, size: 20, color: AppColors.success),
          const SizedBox(width: 12),
          Text(text, style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textPrimary)),
        ],
      ),
    );
  }
}

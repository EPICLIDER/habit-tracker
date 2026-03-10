import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme/app_theme.dart';
import 'providers/habit_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/sign_in_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/morning_selection_screen.dart';
import 'screens/night_selection_screen.dart';
import 'screens/procrastination_screen.dart';
import 'screens/productivity_screen.dart';
import 'screens/choose_habit_screen.dart';
import 'screens/set_goals_screen.dart';
import 'screens/home_screen.dart';
import 'screens/water_tracker_screen.dart';
import 'screens/statistics_screen.dart';
import 'screens/challenges_screen.dart';
import 'screens/challenge_detail_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/select_plan_screen.dart';
import 'screens/payment_details_screen.dart';
import 'screens/add_task_screen.dart';
import 'screens/shop_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HabitProvider()),
      ],
      child: const MainHabitsApp(),
    ),
  );
}

class MainHabitsApp extends StatelessWidget {
  const MainHabitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Main Habits',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/signin': (context) => const SignInScreen(),
        '/signup': (context) => const SignUpScreen(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/morning_selection': (context) => const MorningSelectionScreen(),
        '/night_selection': (context) => const NightSelectionScreen(),
        '/procrastination': (context) => const ProcrastinationScreen(),
        '/productivity': (context) => const ProductivityScreen(),
        '/choose_habit': (context) => const ChooseHabitScreen(),
        '/set_goals': (context) => const SetGoalsScreen(),
        '/dashboard': (context) => const HomeScreen(),
        '/water_detail': (context) => const WaterTrackerScreen(),
        '/stats': (context) => const StatisticsScreen(),
        '/challenges': (context) => const ChallengesScreen(),
        '/challenge_detail': (context) => const ChallengeDetailScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/select_plan': (context) => const SelectPlanScreen(),
        '/payment_details': (context) => const PaymentDetailsScreen(),
        '/add-task': (context) => const AddTaskScreen(),
        '/shop': (context) => const ShopScreen(),
        '/profile': (context) => const ProfileScreen(),
      },
    );
  }
}

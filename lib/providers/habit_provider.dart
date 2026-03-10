import 'package:flutter/material.dart';
import '../models/habit.dart';
import '../theme/app_theme.dart';

class HabitProvider extends ChangeNotifier {
  final List<Habit> _habits = [];
  final List<Challenge> _challenges = [];
  final List<TodoTask> _tasks = [];
  DateTime _selectedDate = DateTime.now();
  int _coins = 0;
  final int _currentStreak = 1;
  TimeOfDay _wakeUpTime = const TimeOfDay(hour: 6, minute: 30);
  TimeOfDay _reflectTime = const TimeOfDay(hour: 22, minute: 0);

  List<Habit> get habits => _habits;
  List<Challenge> get challenges => _challenges;
  List<AppNotification> get notifications => _tasks.map((t) => AppNotification(
    id: t.id,
    title: t.name,
    message: 'Task reminder',
    time: t.date,
    icon: Icons.check_circle_outline,
  )).toList();
  List<TodoTask> get allTasks => _tasks;
  List<TodoTask> get tasksForSelectedDate => _tasks
      .where((t) =>
          t.date.year == _selectedDate.year &&
          t.date.month == _selectedDate.month &&
          t.date.day == _selectedDate.day)
      .toList();
  DateTime get selectedDate => _selectedDate;
  int get coins => _coins;
  int get currentStreak => _currentStreak;
  TimeOfDay get wakeUpTime => _wakeUpTime;
  TimeOfDay get reflectTime => _reflectTime;

  HabitProvider() {
    _loadSampleData();
  }

  void _loadSampleData() {
    _habits.addAll([
      Habit(
        id: '1',
        name: 'Drinking water',
        icon: Icons.water_drop_outlined,
        targetValue: 8,
        unit: 'glasses',
        category: 'Health',
        days: [1, 2, 3, 4, 5, 6, 7],
        color: AppColors.primary,
        currentValues: {DateTime.now().toString().substring(0, 10): 6},
      ),
      Habit(
        id: '2',
        name: 'Morning Yoga',
        icon: Icons.self_improvement,
        targetValue: 30,
        unit: 'minutes',
        category: 'Fitness',
        days: [1, 2, 3, 4, 5],
        color: const Color(0xFF8E97FD),
        currentValues: {DateTime.now().toString().substring(0, 10): 20},
      ),
      Habit(
        id: '3',
        name: 'Cycling',
        icon: Icons.directions_bike,
        targetValue: 60,
        unit: 'minutes',
        category: 'Fitness',
        days: [1, 3, 5],
        color: const Color(0xFFF97794),
        currentValues: {DateTime.now().toString().substring(0, 10): 24},
      ),
      Habit(
        id: '4',
        name: 'Reading',
        icon: Icons.menu_book,
        targetValue: 30,
        unit: 'minutes',
        category: 'Education',
        days: [1, 2, 3, 4, 5, 6, 7],
        color: const Color(0xFF6BCB77),
        currentValues: {DateTime.now().toString().substring(0, 10): 25},
      ),
      Habit(
        id: '5',
        name: 'Morning Walk',
        icon: Icons.directions_walk,
        targetValue: 30,
        unit: 'minutes',
        category: 'Fitness',
        days: [1, 2, 3, 4, 5, 6, 7],
        color: AppColors.accentOrange,
        currentValues: {DateTime.now().toString().substring(0, 10): 15},
      ),
    ]);

    _challenges.addAll([
      Challenge(
        id: '1',
        title: 'Happy morning challenge',
        description:
            'Wake up early and do a 10-minute morning routine for 21 days to build a positive start to your day.',
        imagePath: 'morning',
        durationDays: 21,
        participants: 1250,
      ),
      Challenge(
        id: '2',
        title: 'Drink more water',
        description:
            'Stay hydrated by drinking at least 8 glasses of water every day for 30 days.',
        imagePath: 'water',
        durationDays: 30,
        participants: 3400,
      ),
      Challenge(
        id: '3',
        title: '30-Day Fitness',
        description:
            'Complete a 30-minute workout every day for 30 days to build a lasting fitness habit.',
        imagePath: 'fitness',
        durationDays: 30,
        participants: 2100,
      ),
    ]);

    // Note: Replaced notifications with tasks for now or keep a separate list
    // For now, I'll keep _notifications for existing notification logic

    _tasks.addAll([
      TodoTask(
        id: '1',
        name: 'Pick up groceries',
        date: DateTime.now(),
      ),
      TodoTask(
        id: '2',
        name: 'Meeting with team',
        date: DateTime.now(),
        isCompleted: true,
      ),
      TodoTask(
        id: '3',
        name: 'Plan weekend trip',
        date: DateTime.now().add(const Duration(days: 1)),
      ),
    ]);
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  void setWakeUpTime(TimeOfDay time) {
    _wakeUpTime = time;
    notifyListeners();
  }

  void setReflectTime(TimeOfDay time) {
    _reflectTime = time;
    notifyListeners();
  }

  String _getFormattedDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  void incrementHabitValue(String habitId) {
    final habit = _habits.firstWhere((h) => h.id == habitId);
    String dateKey = _getFormattedDate(_selectedDate);
    double current = habit.currentValues[dateKey] ?? 0;
    
    if (current < habit.targetValue) {
      habit.currentValues[dateKey] = current + 1;
      if (habit.currentValues[dateKey]! >= habit.targetValue) {
        if (!(habit.completionStatus[dateKey] ?? false)) {
          habit.completionStatus[dateKey] = true;
          _coins += 10; // Reward coins for first completion
        }
      }
      notifyListeners();
    }
  }

  void decrementHabitValue(String habitId) {
    final habit = _habits.firstWhere((h) => h.id == habitId);
    String dateKey = _getFormattedDate(_selectedDate);
    double current = habit.currentValues[dateKey] ?? 0;

    if (current > 0) {
      habit.currentValues[dateKey] = current - 1;
      habit.completionStatus[dateKey] = false;
      notifyListeners();
    }
  }

  void toggleHabitCompletion(String habitId) {
    final habit = _habits.firstWhere((h) => h.id == habitId);
    String dateKey = _getFormattedDate(_selectedDate);
    bool isCurrentlyCompleted = habit.completionStatus[dateKey] ?? false;
    
    habit.completionStatus[dateKey] = !isCurrentlyCompleted;
    if (habit.completionStatus[dateKey]!) {
      habit.currentValues[dateKey] = habit.targetValue;
      _coins += 10; // Reward coins
    } else {
      // Optional: decrement coins? Usually better not to for UX
    }
    notifyListeners();
  }

  void joinChallenge(String challengeId) {
    final challenge = _challenges.firstWhere((c) => c.id == challengeId);
    challenge.isJoined = !challenge.isJoined;
    notifyListeners();
  }

  void markNotificationRead(String notificationId) {
    // Implement logic for reading notifications from tasks if needed
  }

  void addHabit(Habit habit) {
    _habits.add(habit);
    notifyListeners();
  }

  void removeHabit(String habitId) {
    _habits.removeWhere((h) => h.id == habitId);
    notifyListeners();
  }

  void addTodoTask(String name, DateTime date) {
    _tasks.add(TodoTask(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      date: date,
    ));
    notifyListeners();
  }

  void toggleTaskCompletion(String taskId) {
    final task = _tasks.firstWhere((t) => t.id == taskId);
    task.isCompleted = !task.isCompleted;
    if (task.isCompleted) {
      _coins += 5; // Smaller reward for tasks
    }
    notifyListeners();
  }

  void spendCoins(int amount) {
    if (_coins >= amount) {
      _coins -= amount;
      notifyListeners();
    }
  }

  void removeTask(String taskId) {
    _tasks.removeWhere((t) => t.id == taskId);
    notifyListeners();
  }
}

import 'package:flutter/material.dart';

class Habit {
  final String id;
  final String name;
  final IconData icon;
  final double targetValue;
  final String unit;
  final String category;
  final List<int> days; // 1=Mon, 7=Sun
  final Color color;
  
  // Track values and completion per date (yyyy-MM-dd)
  Map<String, double> currentValues;
  Map<String, bool> completionStatus;

  Habit({
    required this.id,
    required this.name,
    required this.icon,
    required this.targetValue,
    Map<String, double>? currentValues,
    required this.unit,
    required this.category,
    required this.days,
    required this.color,
    Map<String, bool>? completionStatus,
  }) : this.currentValues = currentValues ?? {},
       this.completionStatus = completionStatus ?? {};

  double getProgress(DateTime date) {
    String dateKey = _formatDate(date);
    double current = currentValues[dateKey] ?? 0;
    return targetValue > 0 ? (current / targetValue).clamp(0.0, 1.0) : 0.0;
  }

  bool isCompletedOn(DateTime date) {
    return completionStatus[_formatDate(date)] ?? false;
  }

  String _formatDate(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }
}

class Challenge {
  final String id;
  final String title;
  final String description;
  final String imagePath;
  final int durationDays;
  final int participants;
  bool isJoined;

  Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.durationDays,
    required this.participants,
    this.isJoined = false,
  });
}

class AppNotification {
  final String id;
  final String title;
  final String message;
  final DateTime time;
  final IconData icon;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.time,
    required this.icon,
    this.isRead = false,
  });
}
class TodoTask {
  final String id;
  final String name;
  final DateTime date;
  bool isCompleted;

  TodoTask({
    required this.id,
    required this.name,
    required this.date,
    this.isCompleted = false,
  });
}

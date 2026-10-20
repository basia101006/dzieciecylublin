import 'package:flutter/material.dart';

class TimelineMilestone {
  final String label;
  final String description;
  final IconData icon;
  final DateTime date;

  TimelineMilestone({
    required this.label,
    required this.description,
    required this.icon,
    required this.date,
  });
}

final List<TimelineMilestone> sampleMilestones = [
  TimelineMilestone(
    label: 'Znaleziono rzecz',
    description: 'Przeglądasz ofertę dziecięcą',
    date: DateTime.now(),
    icon: Icons.search,
  ),
  TimelineMilestone(
    label: 'Zatwierdzono wymianę',
    description: 'Umówiono się na spotkanie',
    date: DateTime.now().add(const Duration(days: 1)),
    icon: Icons.check_circle,
  ),
  TimelineMilestone(
    label: 'Umówiono się',
    description: 'Wybrano datę i miejsce',
    date: DateTime.now().add(const Duration(days: 2)),
    icon: Icons.calendar_today,
  ),
  TimelineMilestone(
    label: 'Odbiór completed',
    description: 'Odebrano rzecz',
    date: DateTime.now().add(const Duration(days: 3)),
    icon: Icons.done,
  ),
];
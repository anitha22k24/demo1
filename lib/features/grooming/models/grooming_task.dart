import 'package:flutter/material.dart';

class GroomingTask {
  final String id;
  final String category;
  final String frequency;
  final String nextDue;
  final IconData icon;
  bool completed;

  GroomingTask({
    required this.id,
    required this.category,
    required this.frequency,
    required this.nextDue,
    required this.icon,
    this.completed = false,
  });
}

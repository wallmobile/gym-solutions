import 'package:flutter/material.dart';

import '../dashboard/new_workout/filter.dart';

class Glucose {
  final String key;
  final String label;
  final String assetPath;
  final TextEditingController controller;
  DateTime selectedDate;
  TimeOfDay selectedTime;
  Filter? unit;

  Glucose({
    required this.key,
    required this.label,
    required this.assetPath,
    required this.controller,
    required this.selectedTime,
    required this.selectedDate,
    this.unit,
  });
}

import 'package:flutter/material.dart';

class StatItem {
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;
  final String number;
  final String label;
  final String change;
  final bool isPositive;

  StatItem({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.number,
    required this.label,
    required this.change,
    required this.isPositive,
  });
}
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

class ReviewModel {
  final String id;
  final String hotelName;
  final int rating;
  final String comment;
  final String userName;
  final String date;

  ReviewModel({
    required this.id,
    required this.hotelName,
    required this.rating,
    required this.comment,
    required this.userName,
    required this.date,
  });
}

class PendingRequest {
  final String id;
  final String hotelName;
  final String location;
  final String license;
  final String date;
  final String status;

  PendingRequest({
    required this.id,
    required this.hotelName,
    required this.location,
    required this.license,
    required this.date,
    required this.status,
  });
}
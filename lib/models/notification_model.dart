import 'dart:ui';

import 'package:flutter/material.dart';

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final String time;
  final bool isRead;
  final IconData icon;
  final Color iconBgColor;
  final Color iconColor;

  const NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.isRead,
    required this.icon,
    required this.iconBgColor,
    required this.iconColor,
  });
}

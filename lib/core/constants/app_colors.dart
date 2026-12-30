import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Brand
  static const primary = Color(0xFF2F6B4F); // forest green
  static const primaryDark = Color(0xFF1E4A36);
  static const primaryLight = Color(0xFFE3EFE7);

  // Accents
  static const accent = Color(0xFFE07A4F); // terracotta
  static const sky = Color(0xFF4F8FD6);
  static const rose = Color(0xFFD9577A);
  static const gold = Color(0xFFF2B84B);

  // Surfaces and text
  static const background = Color(0xFFFAF6EE); // warm cream
  static const surface = Colors.white;
  static const text = Color(0xFF1F2A24);
  static const textLight = Color(0xFF7A857E);
  static const border = Color(0xFFE9E3D5);

  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryDark],
  );
}

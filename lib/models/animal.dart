import 'package:flutter/material.dart';

class Animal {
  final String name;
  final String type;
  final String age;
  final IconData icon;
  final Color color;

  const Animal({
    required this.name,
    required this.type,
    required this.age,
    required this.icon,
    required this.color,
  });
}

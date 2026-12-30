import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';
import '../models/animal.dart';
import '../models/appointment.dart';
import '../models/service_item.dart';

class DummyData {
  DummyData._();

  static const userName = 'Anup';
  static const userEmail = 'anup@example.com';

  static const animals = [
    Animal(
      name: 'Holliesten',
      type: 'Cow',
      age: '4 yrs',
      icon: Icons.pets_rounded,
      color: Color(0xFFF8E2D4),
    ),
    Animal(
      name: 'Billy',
      type: 'Goat',
      age: '2 yrs',
      icon: Icons.pets_rounded,
      color: Color(0xFFDCE8F6),
    ),
    Animal(
      name: 'Daisy',
      type: 'Sheep',
      age: '3 yrs',
      icon: Icons.pets_rounded,
      color: Color(0xFFE3EFE7),
    ),
  ];

  static const services = [
    ServiceItem(
      name: 'Check-up',
      icon: Icons.medical_services_rounded,
      color: AppColors.primary,
    ),
    ServiceItem(
      name: 'Vaccines',
      icon: Icons.vaccines_rounded,
      color: AppColors.sky,
    ),
    ServiceItem(
      name: 'Medicine',
      icon: Icons.medication_rounded,
      color: AppColors.accent,
    ),
    ServiceItem(
      name: 'Emergency',
      icon: Icons.emergency_rounded,
      color: AppColors.rose,
    ),
  ];

  static const appointments = [
    Appointment(
      animal: 'Cow',
      animalName: 'Holliesten',
      service: 'Check-up',
      doctor: 'Dr. Sarah Lee',
      day: '27',
      month: 'NOV',
      weekday: 'Fri',
      time: '10:30 AM',
      status: 'Confirmed',
    ),
    Appointment(
      animal: 'Goat',
      animalName: 'Billy',
      service: 'Vaccination',
      doctor: 'Dr. James Carter',
      day: '30',
      month: 'NOV',
      weekday: 'Mon',
      time: '02:00 PM',
      status: 'Pending',
    ),
  ];
}

import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../data/dummy_data.dart';
import '../../widgets/section_header.dart';
import 'widgets/appointment_card.dart';
import 'widgets/home_header.dart';
import 'widgets/my_animals_list.dart';
import 'widgets/promo_banner.dart';
import 'widgets/quick_stats.dart';
import 'widgets/services_grid.dart';

class HomePage extends StatelessWidget {
  final VoidCallback onBookTap;
  const HomePage({super.key, required this.onBookTap});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(),
              const SizedBox(height: 22),
              PromoBanner(onBook: onBookTap),
              const SizedBox(height: 22),
              const QuickStats(),
              const SizedBox(height: 28),
              const SectionHeader(title: 'Our Services'),
              const SizedBox(height: 16),
              const ServicesGrid(),
              const SizedBox(height: 28),
              SectionHeader(
                title: 'Upcoming Appointments',
                actionText: 'See all',
                onAction: onBookTap,
              ),
              const SizedBox(height: 16),
              for (final a in DummyData.appointments)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: AppointmentCard(appointment: a),
                ),
              const SizedBox(height: 14),
              const SectionHeader(title: 'My Animals'),
              const SizedBox(height: 10),
              const MyAnimalsList(),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        backgroundColor: AppColors.accent,
        foregroundColor: Colors.white,
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        icon: const Icon(Icons.auto_awesome, size: 18),
        label: Text(
          'Ask AI Vet',
          style: AppText.bodyDark.copyWith(color: Colors.white, fontSize: 13.5),
        ),
      ),
    );
  }
}

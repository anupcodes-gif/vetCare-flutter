import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../data/dummy_data.dart';
import '../../../widgets/app_card.dart';

class QuickStats extends StatelessWidget {
  const QuickStats({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      (
        '${DummyData.animals.length}',
        'Animals',
        Icons.pets_rounded,
        AppColors.primary,
      ),
      (
        '${DummyData.appointments.length}',
        'Visits',
        Icons.calendar_month_rounded,
        AppColors.sky,
      ),
      ('1', 'Vaccine due', Icons.vaccines_rounded, AppColors.accent),
    ];

    return Row(
      children: [
        for (int i = 0; i < stats.length; i++) ...[
          Expanded(child: _StatCard(stat: stats[i])),
          if (i != stats.length - 1) const SizedBox(width: 12),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final (String, String, IconData, Color) stat;
  const _StatCard({required this.stat});

  @override
  Widget build(BuildContext context) {
    final (value, label, icon, color) = stat;
    return AppCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.13),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(height: 12),
          Text(value, style: AppText.h1.copyWith(fontSize: 24)),
          Text(label, style: AppText.small.copyWith(fontSize: 11.5)),
        ],
      ),
    );
  }
}

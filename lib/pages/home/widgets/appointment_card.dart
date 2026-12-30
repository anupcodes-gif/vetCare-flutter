import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../models/appointment.dart';
import '../../../widgets/app_card.dart';

class AppointmentCard extends StatelessWidget {
  final Appointment appointment;
  const AppointmentCard({super.key, required this.appointment});

  @override
  Widget build(BuildContext context) {
    final a = appointment;
    final confirmed = a.status == 'Confirmed';

    return AppCard(
      child: Row(
        children: [
          Container(
            width: 58,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  a.day,
                  style: AppText.h2.copyWith(color: AppColors.primary),
                ),
                Text(
                  a.month,
                  style: AppText.small.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${a.animal} · ${a.animalName}', style: AppText.h3),
                const SizedBox(height: 2),
                Text(
                  '${a.service} with ${a.doctor}',
                  style: AppText.small,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 5),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time_rounded,
                      size: 14,
                      color: AppColors.accent,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${a.weekday}, ${a.time}',
                      style: AppText.small.copyWith(
                        color: AppColors.accent,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: confirmed
                  ? AppColors.primaryLight
                  : const Color(0xFFFCEADF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              a.status,
              style: AppText.small.copyWith(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                color: confirmed ? AppColors.primary : AppColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

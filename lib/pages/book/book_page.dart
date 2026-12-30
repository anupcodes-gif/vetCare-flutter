import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/theme/app_text.dart';
import '../../data/dummy_data.dart';
import '../../widgets/primary_button.dart';
import '../home/widgets/appointment_card.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            Text('Appointments', style: AppText.h1),
            const SizedBox(height: 4),
            Text('Your upcoming visits with our vets', style: AppText.body),
            const SizedBox(height: 22),
            for (final a in DummyData.appointments)
              Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: AppointmentCard(appointment: a),
              ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.info_outline_rounded,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'The booking form will be added in the next sprint.',
                      style: AppText.small.copyWith(
                        color: AppColors.primaryDark,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            PrimaryButton(
              text: 'New Appointment',
              onTap: () => ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Coming soon'))),
            ),
          ],
        ),
      ),
    );
  }
}

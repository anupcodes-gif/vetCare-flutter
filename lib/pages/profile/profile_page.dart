import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_text.dart';
import '../../data/dummy_data.dart';
import '../../widgets/app_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      (Icons.pets_rounded, 'My Animals'),
      (Icons.calendar_month_rounded, 'My Appointments'),
      (Icons.notifications_none_rounded, 'Notifications'),
      (Icons.help_outline_rounded, 'Help & Support'),
      (Icons.settings_outlined, 'Settings'),
    ];

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            Text('Profile', style: AppText.h1),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: AppColors.background,
                    child: Text(
                      DummyData.userName[0],
                      style: AppText.h1.copyWith(color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DummyData.userName,
                          style: AppText.h2.copyWith(color: Colors.white),
                        ),
                        Text(
                          DummyData.userEmail,
                          style: AppText.small.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 22),
            AppCard(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Column(
                children: [
                  for (int i = 0; i < items.length; i++) ...[
                    ListTile(
                      leading: Container(
                        width: 42,
                        height: 42,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryLight,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          items[i].$1,
                          size: 20,
                          color: AppColors.primary,
                        ),
                      ),
                      title: Text(items[i].$2, style: AppText.bodyDark),
                      trailing: const Icon(
                        Icons.chevron_right_rounded,
                        color: AppColors.textLight,
                      ),
                      onTap: () {},
                    ),
                    if (i != items.length - 1)
                      const Divider(
                        height: 1,
                        indent: 72,
                        color: AppColors.border,
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 56,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRoutes.login,
                  (_) => false,
                ),
                icon: const Icon(Icons.logout_rounded, color: AppColors.rose),
                label: Text(
                  'Log out',
                  style: AppText.bodyDark.copyWith(color: AppColors.rose),
                ),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.rose, width: 1.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

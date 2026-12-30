import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/routes/app_routes.dart';
import '../../core/theme/app_text.dart';
import '../../widgets/primary_button.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _controller = PageController();
  int _index = 0;

  static const _pages = [
    _OnbData(
      icon: Icons.calendar_month_rounded,
      title: 'Book Visits Easily',
      desc: 'Schedule check-ups, vaccinations and grooming for your animals in just a few taps.',
      color: AppColors.primary,
    ),
    _OnbData(
      icon: Icons.favorite_rounded,
      title: 'Track Animal Health',
      desc: 'Keep vaccination records and medical history of all your animals in one place.',
      color: AppColors.sky,
    ),
    _OnbData(
      icon: Icons.support_agent_rounded,
      title: 'Ask AI Vet Anytime',
      desc: 'Get quick guidance from our AI vet and emergency help whenever you need it.',
      color: AppColors.accent,
    ),
  ];

  void _goLogin() => Navigator.pushReplacementNamed(context, AppRoutes.login);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _pages.length - 1;
    final current = _pages[_index];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Visibility(
                visible: !isLast,
                maintainSize: true,
                maintainAnimation: true,
                maintainState: true,
                child: TextButton(
                  onPressed: _goLogin,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'Skip',
                      style: AppText.small.copyWith(fontSize: 14),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _pages.length,
                onPageChanged: (i) => setState(() => _index = i),
                itemBuilder: (_, i) => _OnboardingSlide(data: _pages[i]),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _pages.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 8,
                  width: _index == i ? 28 : 8,
                  decoration: BoxDecoration(
                    color: _index == i ? current.color : AppColors.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: PrimaryButton(
                text: isLast ? 'Get Started' : 'Next',
                color: current.color,
                onTap: () {
                  if (isLast) {
                    _goLogin();
                  } else {
                    _controller.nextPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatelessWidget {
  final _OnbData data;
  const _OnboardingSlide({required this.data});

  Widget _dot(double size, Color color) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 280,
            height: 280,
            child: Stack(
              alignment: Alignment.center,
              children: [
                _dot(280, data.color.withValues(alpha: 0.10)),
                _dot(208, data.color.withValues(alpha: 0.16)),
                _dot(136, data.color),
                Icon(data.icon, size: 66, color: Colors.white),
                Positioned(top: 18, right: 38, child: _dot(18, AppColors.gold)),
                Positioned(
                  bottom: 30,
                  left: 28,
                  child: _dot(12, AppColors.accent),
                ),
                Positioned(top: 70, left: 10, child: _dot(9, data.color)),
              ],
            ),
          ),
          const SizedBox(height: 36),
          Text(data.title, textAlign: TextAlign.center, style: AppText.h1),
          const SizedBox(height: 12),
          Text(data.desc, textAlign: TextAlign.center, style: AppText.body),
        ],
      ),
    );
  }
}

class _OnbData {
  final IconData icon;
  final String title;
  final String desc;
  final Color color;

  const _OnbData({
    required this.icon,
    required this.title,
    required this.desc,
    required this.color,
  });
}

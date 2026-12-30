import 'package:flutter/material.dart';

import '../../../core/theme/app_shadows.dart';
import '../../../core/theme/app_text.dart';
import '../../../data/dummy_data.dart';

class ServicesGrid extends StatelessWidget {
  const ServicesGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final s in DummyData.services)
          Column(
            children: [
              Container(
                width: 66,
                height: 66,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: AppShadows.soft,
                ),
                child: Icon(s.icon, size: 29, color: s.color),
              ),
              const SizedBox(height: 9),
              Text(s.name, style: AppText.small.copyWith(fontSize: 12)),
            ],
          ),
      ],
    );
  }
}

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/theme/app_text.dart';
import '../../../data/dummy_data.dart';
import '../../../widgets/app_card.dart';

class MyAnimalsList extends StatelessWidget {
  const MyAnimalsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        padding: const EdgeInsets.symmetric(vertical: 10),
        itemCount: DummyData.animals.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (_, i) {
          final a = DummyData.animals[i];
          return SizedBox(
            width: 116,
            child: AppCard(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      color: a.color,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(a.icon, color: AppColors.text, size: 25),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    a.name,
                    style: AppText.h3.copyWith(fontSize: 13.5),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${a.type} · ${a.age}',
                    style: AppText.small.copyWith(fontSize: 11.5),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// مؤشر نقاط مشترك (يُستخدم في Onboarding والكرزل في الرئيسية).
class CarouselDots extends StatelessWidget {
  const CarouselDots({super.key, required this.count, required this.index});

  final int count;
  final int index;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final active = i == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 24 : 7,
          height: 7,
          decoration: BoxDecoration(
            color: active
                ? AppColors.maroon
                : AppColors.maroon.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      }),
    );
  }
}

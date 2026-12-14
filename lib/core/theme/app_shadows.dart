import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppShadows {
  static final List<BoxShadow> soft = [
    BoxShadow(
      color: AppColors.maroon.withValues(alpha: 0.08),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
}

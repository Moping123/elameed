import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class CourseDescription extends StatelessWidget {
  const CourseDescription({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
      child: Text(
        text,
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.muted, height: 1.7),
      ),
    );
  }
}

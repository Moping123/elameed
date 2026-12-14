import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/course_model.dart';
import 'course_card.dart';

class CoursesSliver extends StatelessWidget {
  const CoursesSliver({
    super.key,
    required this.courses,
    required this.onCourseTap,
  });

  final List<CourseModel> courses;
  final ValueChanged<CourseModel> onCourseTap;

  @override
  Widget build(BuildContext context) {
    if (courses.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Center(
            child: Text(
              'لا توجد كورسات متاحة حالياً',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
      sliver: SliverList.separated(
        itemCount: courses.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, i) => CourseCard(
          course: courses[i],
          onTap: () => onCourseTap(courses[i]),
        ),
      ),
    );
  }
}

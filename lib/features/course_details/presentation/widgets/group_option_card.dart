import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/models/course_group_model.dart';

/// كارد قابل للاختيار لموعد/قروب (مثال: 9-11 أو 12-2).
class GroupOptionCard extends StatelessWidget {
  const GroupOptionCard({
    super.key,
    required this.group,
    required this.selected,
    required this.onTap,
  });

  final CourseGroupModel group;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Material(
      color: selected ? AppColors.maroon : AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: selected
                  ? Colors.transparent
                  : AppColors.ink.withValues(alpha: 0.08),
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.access_time_filled_rounded,
                size: 20,
                color: selected ? Colors.white : AppColors.maroon,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.name ?? group.timeRangeLabel,
                      style: text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: selected ? Colors.white : AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      group.days == null
                          ? group.timeRangeLabel
                          : '${group.timeRangeLabel} · ${group.days}',
                      style: text.bodySmall?.copyWith(
                        color: selected
                            ? Colors.white.withValues(alpha: 0.85)
                            : AppColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                selected
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: selected ? Colors.white : AppColors.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

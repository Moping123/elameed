import 'package:flutter/material.dart';

import '../../../../core/widgets/section_title.dart';
import '../../data/models/course_group_model.dart';
import 'group_option_card.dart';

class GroupsSection extends StatelessWidget {
  const GroupsSection({
    super.key,
    required this.groups,
    required this.selectedGroupId,
    required this.onSelected,
  });

  final List<CourseGroupModel> groups;
  final int? selectedGroupId;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    if (groups.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          'اختر الموعد المناسب',
          padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              for (final group in groups) ...[
                GroupOptionCard(
                  group: group,
                  selected: group.id == selectedGroupId,
                  onTap: () => onSelected(group.id),
                ),
                if (group != groups.last) const SizedBox(height: 10),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

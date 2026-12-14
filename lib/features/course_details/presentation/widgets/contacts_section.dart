import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_title.dart';
import '../../data/models/course_contact_model.dart';

class ContactsSection extends StatelessWidget {
  const ContactsSection({
    super.key,
    required this.contacts,
    required this.onContactTap,
  });

  final List<CourseContactModel> contacts;
  final ValueChanged<CourseContactModel> onContactTap;

  @override
  Widget build(BuildContext context) {
    if (contacts.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(
          'تواصل معنا',
          padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
        ),
        SizedBox(
          height: 46,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: contacts.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, i) {
              final contact = contacts[i];
              final isWhatsapp = contact.type == ContactType.whatsapp;
              return ActionChip(
                avatar: Icon(
                  isWhatsapp ? Icons.chat_rounded : Icons.call_rounded,
                  size: 18,
                  color: Colors.white,
                ),
                label: Text(contact.label ?? contact.phone),
                labelStyle: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
                backgroundColor:
                    isWhatsapp ? const Color(0xFF25D366) : AppColors.maroon,
                shape: const StadiumBorder(),
                onPressed: () => onContactTap(contact),
              );
            },
          ),
        ),
      ],
    );
  }
}

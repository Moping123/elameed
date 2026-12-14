import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/error_view.dart';
import '../../data/models/course_contact_model.dart';
import '../../data/repositories/course_details_repository.dart';
import '../bloc/course_details_bloc.dart';
import '../widgets/back_button_circle.dart';
import '../widgets/contacts_section.dart';
import '../widgets/course_description.dart';
import '../widgets/course_hero.dart';
import '../widgets/groups_section.dart';
import '../widgets/order_bottom_bar.dart';
import '../../../order/presentation/pages/order_form_page.dart';

class CourseDetailsPage extends StatelessWidget {
  const CourseDetailsPage({super.key, required this.courseId});

  final int courseId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CourseDetailsBloc(
        context.read<CourseDetailsRepository>(),
      )..add(CourseDetailsStarted(courseId)),
      child: _CourseDetailsView(courseId: courseId),
    );
  }
}

class _CourseDetailsView extends StatelessWidget {
  const _CourseDetailsView({required this.courseId});

  final int courseId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocBuilder<CourseDetailsBloc, CourseDetailsState>(
        builder: (context, state) {
          if (state.status == CourseDetailsStatus.loading ||
              state.status == CourseDetailsStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == CourseDetailsStatus.failure || state.course == null) {
            return Stack(
              children: [
                ErrorView(
                  message: state.errorMessage ?? 'حدث خطأ',
                  onRetry: () => context
                      .read<CourseDetailsBloc>()
                      .add(CourseDetailsStarted(courseId)),
                ),
                const BackButtonCircle(),
              ],
            );
          }

          final course = state.course!;

          return Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          CourseHero(course: course),
                          const BackButtonCircle(),
                        ],
                      ),
                      if (course.description != null)
                        CourseDescription(text: course.description!),
                      GroupsSection(
                        groups: course.groups,
                        selectedGroupId: state.selectedGroupId,
                        onSelected: (id) => context
                            .read<CourseDetailsBloc>()
                            .add(CourseGroupSelected(id)),
                      ),
                      ContactsSection(
                        contacts: course.contacts,
                        onContactTap: _handleContact,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
              OrderBottomBar(
                priceLabel: course.priceLabel,
                enabled: state.selectedGroup != null,
                onOrder: () {
                  final group = state.selectedGroup;
                  if (group == null) return;
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => OrderFormPage(
                        courseId: course.id,
                        courseTitle: course.title,
                        priceLabel: course.priceLabel,
                        group: group,
                      ),
                    ),
                  );
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleContact(CourseContactModel contact) async {
    final uri = contact.type == ContactType.whatsapp
        ? Uri.parse('https://wa.me/${_normalizePhone(contact.phone)}')
        : Uri.parse('tel:${contact.phone}');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  String _normalizePhone(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('249')) return digits;
    if (digits.startsWith('0')) return '249${digits.substring(1)}';
    return digits;
  }
}

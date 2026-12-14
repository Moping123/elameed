import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../course_details/data/models/course_group_model.dart';
import '../../data/repositories/api_order_repository.dart';
import '../bloc/order_form_bloc.dart';
import '../widgets/order_summary_card.dart';
import '../widgets/order_text_field.dart';
import 'order_success_page.dart';

class OrderFormPage extends StatelessWidget {
  const OrderFormPage({
    super.key,
    required this.courseId,
    required this.courseTitle,
    required this.priceLabel,
    required this.group,
  });

  final int courseId;
  final String courseTitle;
  final String priceLabel;
  final CourseGroupModel group;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OrderFormBloc(
        ApiOrderRepository(),
        courseId: courseId,
        groupId: group.id,
      ),
      child: _OrderFormView(
        courseTitle: courseTitle,
        priceLabel: priceLabel,
        group: group,
      ),
    );
  }
}

class _OrderFormView extends StatelessWidget {
  const _OrderFormView({
    required this.courseTitle,
    required this.priceLabel,
    required this.group,
  });

  final String courseTitle;
  final String priceLabel;
  final CourseGroupModel group;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text('تأكيد التسجيل'),
      ),
      body: BlocConsumer<OrderFormBloc, OrderFormState>(
        listenWhen: (previous, current) =>
            current.status == OrderFormStatus.success ||
            current.status == OrderFormStatus.failure,
        listener: (context, state) {
          if (state.status == OrderFormStatus.success) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => const OrderSuccessPage(),
              ),
            );
          } else if (state.status == OrderFormStatus.failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'حدث خطأ')),
            );
          }
        },
        builder: (context, state) {
          final bloc = context.read<OrderFormBloc>();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                OrderSummaryCard(
                  courseTitle: courseTitle,
                  priceLabel: priceLabel,
                  group: group,
                ),
                const SizedBox(height: 24),
                Text(
                  'بياناتك',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 12),
                OrderTextField(
                  label: 'الاسم الكامل',
                  icon: Icons.person_outline_rounded,
                  errorText: state.nameError,
                  onChanged: (v) => bloc.add(OrderNameChanged(v)),
                ),
                const SizedBox(height: 14),
                OrderTextField(
                  label: 'رقم الهاتف',
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  errorText: state.phoneError,
                  onChanged: (v) => bloc.add(OrderPhoneChanged(v)),
                ),
                const SizedBox(height: 14),
                OrderTextField(
                  label: 'السكن',
                  icon: Icons.location_on_outlined,
                  errorText: state.residenceError,
                  onChanged: (v) => bloc.add(OrderResidenceChanged(v)),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: state.isSubmitting
                        ? null
                        : () => bloc.add(const OrderSubmitted()),
                    child: state.isSubmitting
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.4,
                              color: Colors.white,
                            ),
                          )
                        : const Text('تأكيد الطلب'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

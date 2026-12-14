import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_shadows.dart';

/// شريط سفلي ثابت: السعر + زر "سجّل الآن".
class OrderBottomBar extends StatelessWidget {
  const OrderBottomBar({
    super.key,
    required this.priceLabel,
    required this.enabled,
    required this.onOrder,
  });

  final String priceLabel;
  final bool enabled;
  final VoidCallback onOrder;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          boxShadow: AppShadows.soft,
        ),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('السعر',
                    style: text.bodySmall?.copyWith(color: AppColors.muted)),
                Text(
                  priceLabel,
                  style: text.titleLarge?.copyWith(
                    color: AppColors.maroon,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const Spacer(),
            Expanded(
              flex: 2,
              child: FilledButton(
                onPressed: enabled ? onOrder : null,
                child: const Text('سجّل الآن'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

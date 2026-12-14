import 'package:flutter/material.dart';

import '../../../../core/widgets/skeleton_box.dart';
import 'home_header.dart';

/// شكل الشاشة أثناء أول تحميل.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      physics: NeverScrollableScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          HomeHeader(),
          SizedBox(height: 20),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: SkeletonBox(height: 178, radius: 26),
          ),
          SizedBox(height: 32),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                SkeletonBox(height: 124, radius: 24),
                SizedBox(height: 14),
                SkeletonBox(height: 124, radius: 24),
                SizedBox(height: 14),
                SkeletonBox(height: 124, radius: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

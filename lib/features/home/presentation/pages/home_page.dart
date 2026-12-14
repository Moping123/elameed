import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/section_title.dart';
import '../../data/models/banner_model.dart';
import '../../data/models/course_model.dart';
import '../../data/repositories/home_repository.dart';
import '../bloc/home_bloc.dart';
import '../widgets/banners_carousel.dart';
import '../widgets/courses_sliver.dart';
import '../widgets/home_header.dart';
import '../widgets/home_skeleton.dart';
import '../../../course_details/presentation/pages/course_details_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          HomeBloc(context.read<HomeRepository>())..add(const HomeStarted()),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<HomeBloc, HomeState>(
          // فشل التحديث والبيانات موجودة => رسالة خفيفة بدل استبدال الشاشة
          listenWhen: (_, current) =>
              current.status == HomeStatus.failure && current.hasData,
          listener: (context, state) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? 'حدث خطأ')),
            );
          },
          builder: (context, state) {
            final isFirstLoad = !state.hasData &&
                (state.status == HomeStatus.initial ||
                    state.status == HomeStatus.loading);

            if (isFirstLoad) return const HomeSkeleton();

            if (state.status == HomeStatus.failure && !state.hasData) {
              return ErrorView(
                message: state.errorMessage ?? 'حدث خطأ',
                onRetry: () =>
                    context.read<HomeBloc>().add(const HomeStarted()),
              );
            }

            return RefreshIndicator(
              color: AppColors.maroon,
              onRefresh: () => _refresh(context),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  const SliverToBoxAdapter(child: HomeHeader()),
                  if (state.banners.isNotEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 20),
                        child: BannersCarousel(
                          banners: state.banners,
                          onBannerTap: (banner) =>
                              _openBanner(context, banner),
                        ),
                      ),
                    ),
                  const SliverToBoxAdapter(
                    child: SectionTitle('الكورسات المتاحة'),
                  ),
                  CoursesSliver(
                    courses: state.courses,
                    onCourseTap: (course) => _openCourse(context, course),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> _refresh(BuildContext context) {
    final bloc = context.read<HomeBloc>()..add(const HomeRefreshed());
    return bloc.stream.firstWhere((s) => s.status != HomeStatus.refreshing);
  }

  void _openCourse(BuildContext context, CourseModel course) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CourseDetailsPage(courseId: course.id),
      ),
    );
  }

  void _openBanner(BuildContext context, BannerModel banner) {
    // الإعلان قد يكون بدون كورس مرتبط (مجرد إعلان عام)، فما فيش شي نفتحه حينها.
    if (banner.courseId == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => CourseDetailsPage(courseId: banner.courseId!),
      ),
    );
  }
}

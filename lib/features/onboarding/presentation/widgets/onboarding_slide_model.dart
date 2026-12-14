import 'package:flutter/material.dart';

/// محتوى شاشة تعريف واحدة (أيقونة كبيرة + عنوان + وصف).
class OnboardingSlideModel {
  const OnboardingSlideModel({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

const onboardingSlides = [
  OnboardingSlideModel(
    icon: Icons.menu_book_rounded,
    title: 'كورسات متنوعة',
    description:
        'ICDL، لغات، محاسبة، تصميم وأكتر — كل الكورسات اللي محتاجها في مكان واحد.',
  ),
  OnboardingSlideModel(
    icon: Icons.schedule_rounded,
    title: 'اختر الموعد المناسب',
    description:
        'كل كورس ليهو أكتر من موعد (صباحي ومسائي)، اختر اللي يناسب وقتك.',
  ),
  OnboardingSlideModel(
    icon: Icons.touch_app_rounded,
    title: 'سجّل بضغطة واحدة',
    description:
        'اكتب اسمك ورقمك وسكنك، وفريقنا يتواصل معاك لتأكيد التسجيل فوراً.',
  ),
];

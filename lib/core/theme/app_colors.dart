import 'package:flutter/material.dart';

/// ألوان هوية مركز العميد (مأخوذة من الشعار).
abstract final class AppColors {
  static const maroon = Color(0xFF8E1B2E);
  static const maroonDark = Color(0xFF5E0F1E);
  static const orange = Color(0xFFD8481E);

  static const background = Color(0xFFFAF6F4);
  static const surface = Colors.white;
  static const ink = Color(0xFF2B1A1D);
  static const muted = Color(0xFF8A7B7E);

  static const primaryGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [maroon, maroonDark],
  );

  static const accentGradient = LinearGradient(
    begin: Alignment.topRight,
    end: Alignment.bottomLeft,
    colors: [orange, maroon],
  );
}

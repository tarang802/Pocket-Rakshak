import 'package:flutter/material.dart';

/// Shared color tokens — kept in sync with the pitch-deck palette so the
/// live app and the demo slides look like the same product.
class AppColors {
  AppColors._();

  static const Color terracotta = Color(0xFFB85042);
  static const Color sage = Color(0xFF5C7A5C);
  static const Color ink = Color(0xFF2B2620);
  static const Color cream = Color(0xFFF5F1E8);
}

class AppTheme {
  AppTheme._();

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.terracotta,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: AppColors.cream,
    );
  }

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.terracotta,
        brightness: Brightness.dark,
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => _buildTheme(
    brightness: Brightness.light,
    tokens: NoticeThemeTokens.light,
    scaffoldBg: AppColors.backgroundLight,
  );

  static ThemeData get dark => _buildTheme(
    brightness: Brightness.dark,
    tokens: NoticeThemeTokens.dark,
    scaffoldBg: AppColors.backgroundDark,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required NoticeThemeTokens tokens,
    required Color scaffoldBg,
  }) {
    final isLight = brightness == Brightness.light;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: tokens.primaryAccent,
      onPrimary: Colors.white,
      secondary: tokens.softAccentSurface,
      onSecondary: tokens.ink,
      error: tokens.errorAccent,
      onError: Colors.white,
      surface: tokens.cardSurface,
      onSurface: tokens.ink,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBg,
      extensions: [tokens],
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBg,
        foregroundColor: tokens.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: tokens.snackbarBackground,
        contentTextStyle: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        actionTextColor: const Color(0xFFF59E0B),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerColor: isLight ? AppColors.borderLight : AppColors.borderDark,
    );
  }
}

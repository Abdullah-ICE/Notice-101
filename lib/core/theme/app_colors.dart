import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF0891B2);
  static const Color primarySoftLight = Color(0xFFE6F6FA);
  static const Color inkLight = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);

  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color borderLight = Color(0xFFE2E8F0);
  static const Color mutedInkLight = Color(0xFF64748B);
  static const Color skeletonLight = Color(0xFFE2E8F0);
  static const Color snackbarBgLight = Color(0xFF0F2530);

  static const Color primarySoftDark = Color(0xFF103845);
  static const Color backgroundDark = Color(0xFF0B161E);
  static const Color surfaceDark = Color(0xFF132430);
  static const Color borderDark = Color(0xFF223947);
  static const Color inkDark = Color(0xFFF1F5F9);
  static const Color mutedInkDark = Color(0xFF94A3B8);
  static const Color skeletonDark = Color(0xFF1E3442);
  static const Color snackbarBgDark = Color(0xFF1E3442);
}

@immutable
class NoticeThemeTokens extends ThemeExtension<NoticeThemeTokens> {
  const NoticeThemeTokens({
    required this.primaryAccent,
    required this.softAccentSurface,
    required this.ink,
    required this.mutedInk,
    required this.cardSurface,
    required this.cardReadSurface,
    required this.cardBorder,
    required this.unreadBorder,
    required this.errorAccent,
    required this.errorSoftSurface,
    required this.skeletonBase,
    required this.snackbarBackground,
  });

  final Color primaryAccent;
  final Color softAccentSurface;
  final Color ink;
  final Color mutedInk;
  final Color cardSurface;
  final Color cardReadSurface;
  final Color cardBorder;
  final Color unreadBorder;
  final Color errorAccent;
  final Color errorSoftSurface;
  final Color skeletonBase;
  final Color snackbarBackground;

  static const light = NoticeThemeTokens(
    primaryAccent: AppColors.primary,
    softAccentSurface: AppColors.primarySoftLight,
    ink: AppColors.inkLight,
    mutedInk: AppColors.mutedInkLight,
    cardSurface: AppColors.surfaceLight,
    cardReadSurface: Color(0xFFF3F6F9),
    cardBorder: AppColors.borderLight,
    unreadBorder: Color(0xFF9BD9E8),
    errorAccent: AppColors.error,
    errorSoftSurface: Color(0xFFFDECEC),
    skeletonBase: AppColors.skeletonLight,
    snackbarBackground: AppColors.snackbarBgLight,
  );

  static const dark = NoticeThemeTokens(
    primaryAccent: AppColors.primary,
    softAccentSurface: AppColors.primarySoftDark,
    ink: AppColors.inkDark,
    mutedInk: AppColors.mutedInkDark,
    cardSurface: AppColors.surfaceDark,
    cardReadSurface: Color(0xFF0E1D27),
    cardBorder: AppColors.borderDark,
    unreadBorder: Color(0xFF1A6A82),
    errorAccent: AppColors.error,
    errorSoftSurface: Color(0xFF3A1B1E),
    skeletonBase: AppColors.skeletonDark,
    snackbarBackground: AppColors.snackbarBgDark,
  );

  @override
  NoticeThemeTokens copyWith({
    Color? primaryAccent,
    Color? softAccentSurface,
    Color? ink,
    Color? mutedInk,
    Color? cardSurface,
    Color? cardReadSurface,
    Color? cardBorder,
    Color? unreadBorder,
    Color? errorAccent,
    Color? errorSoftSurface,
    Color? skeletonBase,
    Color? snackbarBackground,
  }) {
    return NoticeThemeTokens(
      primaryAccent: primaryAccent ?? this.primaryAccent,
      softAccentSurface: softAccentSurface ?? this.softAccentSurface,
      ink: ink ?? this.ink,
      mutedInk: mutedInk ?? this.mutedInk,
      cardSurface: cardSurface ?? this.cardSurface,
      cardReadSurface: cardReadSurface ?? this.cardReadSurface,
      cardBorder: cardBorder ?? this.cardBorder,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      errorAccent: errorAccent ?? this.errorAccent,
      errorSoftSurface: errorSoftSurface ?? this.errorSoftSurface,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      snackbarBackground: snackbarBackground ?? this.snackbarBackground,
    );
  }

  @override
  NoticeThemeTokens lerp(ThemeExtension<NoticeThemeTokens>? other, double t) {
    if (other is! NoticeThemeTokens) return this;
    return NoticeThemeTokens(
      primaryAccent: Color.lerp(primaryAccent, other.primaryAccent, t)!,
      softAccentSurface: Color.lerp(
        softAccentSurface,
        other.softAccentSurface,
        t,
      )!,
      ink: Color.lerp(ink, other.ink, t)!,
      mutedInk: Color.lerp(mutedInk, other.mutedInk, t)!,
      cardSurface: Color.lerp(cardSurface, other.cardSurface, t)!,
      cardReadSurface: Color.lerp(cardReadSurface, other.cardReadSurface, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      errorAccent: Color.lerp(errorAccent, other.errorAccent, t)!,
      errorSoftSurface: Color.lerp(
        errorSoftSurface,
        other.errorSoftSurface,
        t,
      )!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      snackbarBackground: Color.lerp(
        snackbarBackground,
        other.snackbarBackground,
        t,
      )!,
    );
  }
}

extension NoticeThemeContext on BuildContext {
  NoticeThemeTokens get noticeTokens =>
      Theme.of(this).extension<NoticeThemeTokens>() ?? NoticeThemeTokens.light;
}

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';

class EmptyStateView extends StatelessWidget {
  const EmptyStateView({super.key, required this.isUnreadFilter});

  final bool isUnreadFilter;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTokens;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: tokens.softAccentSurface,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUnreadFilter
                    ? Icons.check_circle_outline_rounded
                    : Icons.campaign_outlined,
                size: 34,
                color: tokens.primaryAccent,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              isUnreadFilter ? 'unread_empty_title'.tr() : 'empty_title'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: tokens.ink,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              isUnreadFilter
                  ? 'unread_empty_subtitle'.tr()
                  : 'empty_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: tokens.mutedInk,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

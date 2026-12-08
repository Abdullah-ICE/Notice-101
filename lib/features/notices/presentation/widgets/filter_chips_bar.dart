import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/notice_filter.dart';

class FilterChipsBar extends StatelessWidget {
  const FilterChipsBar({
    super.key,
    required this.selectedFilter,
    required this.unreadCount,
    required this.onSelected,
  });

  final NoticeFilter selectedFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTokens;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        children: NoticeFilter.values.map((filter) {
          final isSelected = filter == selectedFilter;
          final showBadge = filter == NoticeFilter.unread && unreadCount > 0;

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.xs),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.chipRadius),
              onTap: () => onSelected(filter),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm + 2,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? tokens.primaryAccent : tokens.cardSurface,
                  borderRadius: BorderRadius.circular(AppSpacing.chipRadius),
                  border: Border.all(
                    color: isSelected
                        ? tokens.primaryAccent
                        : tokens.cardBorder,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _labelFor(filter),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: isSelected ? Colors.white : tokens.ink,
                      ),
                    ),
                    if (showBadge) ...[
                      const SizedBox(width: AppSpacing.xxs + 2),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 1,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white.withValues(alpha: 0.25)
                              : tokens.softAccentSurface,
                          borderRadius: BorderRadius.circular(
                            AppSpacing.badgeRadius,
                          ),
                        ),
                        child: Text(
                          '$unreadCount',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: isSelected
                                ? Colors.white
                                : tokens.primaryAccent,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  String _labelFor(NoticeFilter filter) {
    return switch (filter) {
      NoticeFilter.all => 'filter_all'.tr(),
      NoticeFilter.unread => 'filter_unread'.tr(),
      NoticeFilter.exams => 'filter_exams'.tr(),
      NoticeFilter.classes => 'filter_classes'.tr(),
      NoticeFilter.general => 'filter_general'.tr(),
    };
  }
}

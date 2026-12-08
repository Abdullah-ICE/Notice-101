import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isInFlight,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isInFlight;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTokens;
    final lang = context.locale.languageCode;
    final isUnread = !notice.isRead;

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        return false;
      },
      background: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        decoration: BoxDecoration(
          color: tokens.primaryAccent.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
        ),
        alignment: Alignment.centerRight,
        child: Icon(
          isUnread
              ? Icons.mark_email_read_outlined
              : Icons.mark_email_unread_outlined,
          color: tokens.primaryAccent,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Material(
          color: isUnread ? tokens.cardSurface : tokens.cardReadSurface,
          borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
          child: InkWell(
            borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.cardRadius),
                border: Border.all(
                  color: isUnread ? tokens.unreadBorder : tokens.cardBorder,
                  width: isUnread ? 1.3 : 1.0,
                ),
              ),
              padding: const EdgeInsets.all(AppSpacing.md),
              child: AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CategoryIconBox(
                          category: notice.category,
                          isUnread: isUnread,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isUnread) ...[
                                    Container(
                                      margin: const EdgeInsets.only(
                                        top: 6,
                                        right: 6,
                                      ),
                                      width: 8,
                                      height: 8,
                                      decoration: BoxDecoration(
                                        color: tokens.primaryAccent,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ],
                                  Expanded(
                                    child: Text(
                                      notice.localizedTitle(lang),
                                      style: TextStyle(
                                        fontSize: 15,
                                        height: 1.3,
                                        fontWeight: isUnread
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                        color: isUnread
                                            ? tokens.ink
                                            : tokens.mutedInk,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.xxs),
                              Text(
                                '${notice.publishedAt} · ${_categoryLabel(notice.category)}',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: tokens.mutedInk,
                                  fontWeight: isUnread
                                      ? FontWeight.w500
                                      : FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (isUnread)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: tokens.softAccentSurface,
                                  borderRadius: BorderRadius.circular(
                                    AppSpacing.badgeRadius,
                                  ),
                                ),
                                child: Text(
                                  'badge_new'.tr(),
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w700,
                                    color: tokens.primaryAccent,
                                  ),
                                ),
                              ),
                            const SizedBox(height: AppSpacing.xxs),
                            Icon(
                              isExpanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              size: 18,
                              color: tokens.mutedInk,
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (isExpanded) ...[
                      const SizedBox(height: AppSpacing.sm),
                      Divider(height: 1, color: tokens.cardBorder),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        notice.localizedBody(lang),
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: tokens.ink,
                        ),
                      ),
                      if (notice.attachmentUrl != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        ActionChip(
                          avatar: Icon(
                            Icons.link_rounded,
                            size: 16,
                            color: tokens.primaryAccent,
                          ),
                          label: Text(
                            'attachment_label'.tr(),
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: tokens.primaryAccent,
                            ),
                          ),
                          backgroundColor: tokens.softAccentSurface,
                          side: BorderSide(color: tokens.unreadBorder),
                          onPressed: () =>
                              onAttachmentTap(notice.attachmentUrl!),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => 'category_exams'.tr(),
      NoticeCategory.classes => 'category_classes'.tr(),
      NoticeCategory.general => 'category_general'.tr(),
    };
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final tokens = context.noticeTokens;

    final iconData = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.info_outline_rounded,
    };

    return Opacity(
      opacity: isUnread ? 1.0 : 0.55,
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: isUnread ? tokens.softAccentSurface : tokens.skeletonBase,
          borderRadius: BorderRadius.circular(AppSpacing.iconBoxRadius),
        ),
        child: Icon(
          iconData,
          size: 20,
          color: isUnread ? tokens.primaryAccent : tokens.mutedInk,
        ),
      ),
    );
  }
}

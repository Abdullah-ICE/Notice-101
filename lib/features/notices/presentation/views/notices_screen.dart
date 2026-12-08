import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/notice_filter.dart';
import '../state/notices_ui_event.dart';
import '../state/notices_ui_state.dart';
import '../viewmodels/notices_viewmodel.dart';
import '../widgets/debug_switch_sheet.dart';
import '../widgets/empty_state_view.dart';
import '../widgets/error_state_view.dart';
import '../widgets/filter_chips_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/skeleton_notice_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesViewModelProvider);
    final vm = ref.read(noticesViewModelProvider.notifier);
    final tokens = context.noticeTokens;

    ref.listen<NoticesUiEvent?>(
      noticesViewModelProvider.select((s) => s.pendingEvent),
      (previous, next) {
        if (next == null) return;
        _handleEvent(context, vm, next);
        vm.consumeEvent();
      },
    );

    final showMarkAll =
        state.status == NoticesLoadStatus.loaded && state.unreadCount > 0;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: AppSpacing.md,
        title: GestureDetector(
          onLongPress: () => _openDebugSheet(context),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'app_title'.tr(),
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: tokens.ink,
                ),
              ),
              if (state.status == NoticesLoadStatus.loaded &&
                  state.unreadCount > 0) ...[
                const SizedBox(width: AppSpacing.xs),
                Semantics(
                  label: 'unread_count_a11y'.tr(
                    namedArgs: {'count': '${state.unreadCount}'},
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: tokens.softAccentSurface,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.badgeRadius,
                      ),
                    ),
                    child: Text(
                      '${state.unreadCount}',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: tokens.primaryAccent,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          if (showMarkAll)
            TextButton(
              onPressed: state.isMarkingAllRead ? null : vm.onMarkAllRead,
              child: Text(
                'mark_all_read'.tr(),
                style: TextStyle(
                  color: state.isMarkingAllRead
                      ? tokens.mutedInk
                      : tokens.primaryAccent,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          IconButton(
            tooltip: 'debug_title'.tr(),
            icon: Icon(Icons.tune_rounded, color: tokens.mutedInk, size: 20),
            onPressed: () => _openDebugSheet(context),
          ),
        ],
      ),
      body: Column(
        children: [
          if (state.status == NoticesLoadStatus.loaded)
            FilterChipsBar(
              selectedFilter: state.selectedFilter,
              unreadCount: state.unreadCount,
              onSelected: vm.onFilterSelected,
            ),
          Expanded(child: _buildBody(context, state, vm)),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NoticesUiState state,
    NoticesViewModel vm,
  ) {
    return switch (state.status) {
      NoticesLoadStatus.loading => const SkeletonNoticeList(),
      NoticesLoadStatus.error => ErrorStateView(onRetry: vm.loadNotices),
      NoticesLoadStatus.empty => RefreshIndicator(
        onRefresh: vm.onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: const EmptyStateView(isUnreadFilter: false),
            ),
          ],
        ),
      ),
      NoticesLoadStatus.loaded => _buildLoadedList(state, vm),
    };
  }

  Widget _buildLoadedList(NoticesUiState state, NoticesViewModel vm) {
    final visible = state.filteredNotices;

    if (visible.isEmpty) {
      return RefreshIndicator(
        onRefresh: vm.onRefresh,
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyStateView(
                isUnreadFilter: state.selectedFilter == NoticeFilter.unread,
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: vm.onRefresh,
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.xs,
          AppSpacing.md,
          AppSpacing.xl,
        ),
        itemCount: visible.length,
        itemBuilder: (context, index) {
          final notice = visible[index];
          return NoticeCard(
            notice: notice,
            isExpanded: state.isExpanded(notice.id),
            isInFlight: state.isInFlight(notice.id),
            onTap: () => vm.onNoticeTapped(notice.id),
            onSwipeToggleRead: () => vm.onToggleReadState(notice.id),
            onAttachmentTap: vm.onAttachmentTapped,
          );
        },
      ),
    );
  }

  void _handleEvent(
    BuildContext context,
    NoticesViewModel vm,
    NoticesUiEvent event,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    switch (event) {
      case SaveFailedEvent():
        messenger.showSnackBar(
          SnackBar(
            content: Text('save_failed_message'.tr()),
            action: SnackBarAction(
              label: 'retry_upper'.tr(),
              onPressed: () => vm.onRetryFailedSave(event),
            ),
          ),
        );
      case ReadStateToggledEvent(:final noticeId, :final isRead):
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              isRead
                  ? 'marked_read_snackbar'.tr()
                  : 'marked_unread_snackbar'.tr(),
            ),
            action: SnackBarAction(
              label: 'undo'.tr(),
              onPressed: () => vm.onToggleReadState(noticeId, emitUndo: false),
            ),
          ),
        );
      case AttachmentTappedEvent(:final url):
        messenger.showSnackBar(
          SnackBar(
            content: Text('attachment_opened'.tr(namedArgs: {'url': url})),
          ),
        );
    }
  }

  void _openDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      builder: (_) => const DebugSwitchSheet(),
    );
  }
}

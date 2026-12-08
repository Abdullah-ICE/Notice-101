import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/notice_repository_provider.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_filter.dart';
import '../../domain/repositories/notice_repository.dart';
import '../state/notices_ui_event.dart';
import '../state/notices_ui_state.dart';

part 'notices_viewmodel.g.dart';

@riverpod
class NoticesViewModel extends _$NoticesViewModel {
  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  @override
  NoticesUiState build() {
    Future.microtask(loadNotices);
    return const NoticesUiState(status: NoticesLoadStatus.loading);
  }

  Future<void> loadNotices({bool showLoading = true}) async {
    if (showLoading) {
      state = state.copyWith(status: NoticesLoadStatus.loading);
    }
    try {
      final notices = await _repository.getNotices();
      state = state.copyWith(
        status: notices.isEmpty
            ? NoticesLoadStatus.empty
            : NoticesLoadStatus.loaded,
        allNotices: notices,
      );
    } catch (_) {
      state = state.copyWith(status: NoticesLoadStatus.error);
    }
  }

  Future<void> onRefresh() => loadNotices(showLoading: false);

  void onFilterSelected(NoticeFilter filter) {
    state = state.copyWith(selectedFilter: filter);
  }

  Future<void> onNoticeTapped(String id) async {
    final expanded = Set<String>.from(state.expandedNoticeIds);
    if (expanded.contains(id)) {
      expanded.remove(id);
    } else {
      expanded.add(id);
    }
    state = state.copyWith(expandedNoticeIds: expanded);

    final index = state.allNotices.indexWhere((n) => n.id == id);
    if (index == -1) return;
    final target = state.allNotices[index];

    if (target.isRead || state.inFlightReadIds.contains(id)) {
      return;
    }

    await _optimisticMarkSingleRead(id);
  }

  Future<void> _optimisticMarkSingleRead(String id) async {
    final inFlight = Set<String>.from(state.inFlightReadIds)..add(id);
    final updated = _updateNoticeReadFlag(state.allNotices, id, isRead: true);

    state = state.copyWith(allNotices: updated, inFlightReadIds: inFlight);

    try {
      await _repository.markAsRead(id);
    } catch (_) {
      final rolledBack = _updateNoticeReadFlag(
        state.allNotices,
        id,
        isRead: false,
      );
      state = state.copyWith(
        allNotices: rolledBack,
        pendingEvent: NoticesUiEvent.saveFailed(noticeId: id),
      );
    } finally {
      final remaining = Set<String>.from(state.inFlightReadIds)..remove(id);
      state = state.copyWith(inFlightReadIds: remaining);
    }
  }

  Future<void> onMarkAllRead() async {
    if (state.isMarkingAllRead || state.unreadCount == 0) return;

    final previousNotices = List<Notice>.from(state.allNotices);
    final optimistic = state.allNotices
        .map((n) => n.copyWith(isRead: true))
        .toList();

    state = state.copyWith(isMarkingAllRead: true, allNotices: optimistic);

    try {
      await _repository.markAllRead();
    } catch (_) {
      state = state.copyWith(
        allNotices: previousNotices,
        pendingEvent: const NoticesUiEvent.saveFailed(isMarkAll: true),
      );
    } finally {
      state = state.copyWith(isMarkingAllRead: false);
    }
  }

  Future<void> onToggleReadState(String id, {bool emitUndo = true}) async {
    if (state.inFlightReadIds.contains(id)) return;
    final index = state.allNotices.indexWhere((n) => n.id == id);
    if (index == -1) return;

    final previous = state.allNotices[index];
    final nextRead = !previous.isRead;
    final inFlight = Set<String>.from(state.inFlightReadIds)..add(id);

    state = state.copyWith(
      allNotices: _updateNoticeReadFlag(state.allNotices, id, isRead: nextRead),
      inFlightReadIds: inFlight,
    );

    try {
      await _repository.setReadState(id, isRead: nextRead);
      if (emitUndo) {
        state = state.copyWith(
          pendingEvent: NoticesUiEvent.readStateToggled(
            noticeId: id,
            isRead: nextRead,
          ),
        );
      }
    } catch (_) {
      state = state.copyWith(
        allNotices: _updateNoticeReadFlag(
          state.allNotices,
          id,
          isRead: previous.isRead,
        ),
        pendingEvent: NoticesUiEvent.saveFailed(noticeId: id),
      );
    } finally {
      final remaining = Set<String>.from(state.inFlightReadIds)..remove(id);
      state = state.copyWith(inFlightReadIds: remaining);
    }
  }

  Future<void> onRetryFailedSave(SaveFailedEvent event) async {
    if (event.isMarkAll) {
      await onMarkAllRead();
    } else if (event.noticeId != null) {
      if (!state.inFlightReadIds.contains(event.noticeId!)) {
        await _optimisticMarkSingleRead(event.noticeId!);
      }
    }
  }

  void onAttachmentTapped(String url) {
    state = state.copyWith(
      pendingEvent: NoticesUiEvent.attachmentTapped(url: url),
    );
  }

  void consumeEvent() {
    if (state.pendingEvent != null) {
      state = state.copyWith(pendingEvent: null);
    }
  }

  bool get debugFailNextLoadOnce =>
      ref.read(mockDebugSettingsProvider).failNextLoadOnce;

  bool get debugFailNextSaveOnce =>
      ref.read(mockDebugSettingsProvider).failNextSaveOnce;

  bool get debugUseFastDelay =>
      ref.read(mockDebugSettingsProvider).useFastDelay;

  bool get debugSimulateEmpty =>
      ref.read(mockDebugSettingsProvider).simulateEmptyResponse;

  void setDebugFailNextLoadOnce(bool value) {
    ref.read(mockDebugSettingsProvider).failNextLoadOnce = value;
  }

  void setDebugFailNextSaveOnce(bool value) {
    ref.read(mockDebugSettingsProvider).failNextSaveOnce = value;
  }

  void setDebugUseFastDelay(bool value) {
    ref.read(mockDebugSettingsProvider).useFastDelay = value;
  }

  void setDebugSimulateEmpty(bool value) {
    ref.read(mockDebugSettingsProvider).simulateEmptyResponse = value;
    loadNotices();
  }

  Future<void> resetAllReadFlags() async {
    await _repository.resetLocalReadState();
    await loadNotices();
  }

  List<Notice> _updateNoticeReadFlag(
    List<Notice> list,
    String id, {
    required bool isRead,
  }) {
    return [
      for (final item in list)
        if (item.id == id) item.copyWith(isRead: isRead) else item,
    ];
  }
}

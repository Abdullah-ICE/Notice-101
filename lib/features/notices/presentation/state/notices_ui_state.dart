import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_filter.dart';
import 'notices_ui_event.dart';

part 'notices_ui_state.freezed.dart';

enum NoticesLoadStatus { loading, loaded, empty, error }

@freezed
abstract class NoticesUiState with _$NoticesUiState {
  const NoticesUiState._();

  const factory NoticesUiState({
    @Default(NoticesLoadStatus.loading) NoticesLoadStatus status,
    @Default(<Notice>[]) List<Notice> allNotices,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    @Default(<String>{}) Set<String> expandedNoticeIds,
    @Default(<String>{}) Set<String> inFlightReadIds,
    @Default(false) bool isMarkingAllRead,
    NoticesUiEvent? pendingEvent,
  }) = _NoticesUiState;

  int get unreadCount => allNotices.where((n) => !n.isRead).length;

  List<Notice> get filteredNotices =>
      allNotices.where((n) => selectedFilter.matches(n)).toList();

  bool isExpanded(String id) => expandedNoticeIds.contains(id);

  bool isInFlight(String id) => inFlightReadIds.contains(id);
}

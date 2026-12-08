import 'package:freezed_annotation/freezed_annotation.dart';

part 'notices_ui_event.freezed.dart';

@freezed
sealed class NoticesUiEvent with _$NoticesUiEvent {
  const factory NoticesUiEvent.saveFailed({
    String? noticeId,
    @Default(false) bool isMarkAll,
  }) = SaveFailedEvent;

  const factory NoticesUiEvent.readStateToggled({
    required String noticeId,
    required bool isRead,
  }) = ReadStateToggledEvent;

  const factory NoticesUiEvent.attachmentTapped({required String url}) =
      AttachmentTappedEvent;
}

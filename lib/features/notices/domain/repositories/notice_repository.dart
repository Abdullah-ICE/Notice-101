import '../entities/notice.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> getNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<int> markAllRead();

  Future<void> setReadState(String id, {required bool isRead});

  Future<void> resetLocalReadState();
}

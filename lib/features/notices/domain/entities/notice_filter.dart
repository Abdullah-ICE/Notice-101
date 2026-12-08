import 'notice.dart';

enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  bool matches(Notice notice) {
    return switch (this) {
      NoticeFilter.all => true,
      NoticeFilter.unread => !notice.isRead,
      NoticeFilter.exams => notice.category == NoticeCategory.exams,
      NoticeFilter.classes => notice.category == NoticeCategory.classes,
      NoticeFilter.general => notice.category == NoticeCategory.general,
    };
  }
}

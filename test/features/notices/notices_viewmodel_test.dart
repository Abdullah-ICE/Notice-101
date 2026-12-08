import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notice_101/features/notices/data/repositories/notice_repository_provider.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/state/notices_ui_event.dart';
import 'package:notice_101/features/notices/presentation/state/notices_ui_state.dart';
import 'package:notice_101/features/notices/presentation/viewmodels/notices_viewmodel.dart';

class MockNoticeRepository extends Mock implements NoticeRepository {}

void main() {
  late MockNoticeRepository mockRepository;

  final sampleNotices = [
    const Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Math moves to 5 PM.',
      bodyBn: 'গণিত বিকাল ৫টায়।',
      publishedAt: '09:45:00',
      isRead: false,
    ),
    const Notice(
      id: 'n_002',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 tomorrow.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল।',
      publishedAt: '16:00:01',
      isRead: false,
    ),
    const Notice(
      id: 'n_003',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Monday off.',
      bodyBn: 'সোমবার ছুটি।',
      publishedAt: '11:59:59',
      isRead: true,
    ),
  ];

  ProviderContainer createContainer() {
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(mockRepository)],
    );
    container.listen(noticesViewModelProvider, (_, _) {});
    addTearDown(container.dispose);
    return container;
  }

  setUp(() {
    mockRepository = MockNoticeRepository();
  });

  group('NoticesViewModel', () {
    test('loads notices and computes unreadCount', () async {
      when(
        () => mockRepository.getNotices(),
      ).thenAnswer((_) async => sampleNotices);

      final container = createContainer();
      expect(
        container.read(noticesViewModelProvider).status,
        NoticesLoadStatus.loading,
      );

      await container.read(noticesViewModelProvider.notifier).loadNotices();
      final state = container.read(noticesViewModelProvider);

      expect(state.status, NoticesLoadStatus.loaded);
      expect(state.allNotices.length, 3);
      expect(state.unreadCount, 2);
    });

    test('sets empty status when repository returns empty list', () async {
      when(() => mockRepository.getNotices()).thenAnswer((_) async => []);

      final container = createContainer();
      await container.read(noticesViewModelProvider.notifier).loadNotices();

      expect(
        container.read(noticesViewModelProvider).status,
        NoticesLoadStatus.empty,
      );
    });

    test('sets error status when repository throws', () async {
      when(() => mockRepository.getNotices()).thenThrow(Exception('offline'));

      final container = createContainer();
      await container.read(noticesViewModelProvider.notifier).loadNotices();

      expect(
        container.read(noticesViewModelProvider).status,
        NoticesLoadStatus.error,
      );
    });

    test(
      'tapping unread notice expands in place, marks read optimistically, and protects against double taps',
      () async {
        final completer = Completer<void>();
        when(
          () => mockRepository.getNotices(),
        ).thenAnswer((_) async => sampleNotices);
        when(
          () => mockRepository.markAsRead('n_001'),
        ).thenAnswer((_) => completer.future);

        final container = createContainer();
        final vm = container.read(noticesViewModelProvider.notifier);
        await Future<void>.delayed(Duration.zero);

        // First tap
        final firstTap = vm.onNoticeTapped('n_001');
        var state = container.read(noticesViewModelProvider);
        expect(state.isExpanded('n_001'), isTrue);
        expect(state.unreadCount, 1);
        expect(state.isInFlight('n_001'), isTrue);

        // Rapid second tap while in-flight should not fire another markAsRead
        await vm.onNoticeTapped('n_001');
        verify(() => mockRepository.markAsRead('n_001')).called(1);

        completer.complete();
        await firstTap;

        state = container.read(noticesViewModelProvider);
        expect(state.isInFlight('n_001'), isFalse);
        expect(state.allNotices.first.isRead, isTrue);
      },
    );

    test(
      'rolls back single read and emits SaveFailedEvent on failure',
      () async {
        when(
          () => mockRepository.getNotices(),
        ).thenAnswer((_) async => sampleNotices);
        when(
          () => mockRepository.markAsRead('n_001'),
        ).thenThrow(Exception('save_failed'));

        final container = createContainer();
        final vm = container.read(noticesViewModelProvider.notifier);
        await Future<void>.delayed(Duration.zero);

        await vm.onNoticeTapped('n_001');
        final state = container.read(noticesViewModelProvider);

        expect(state.allNotices.first.isRead, isFalse);
        expect(state.unreadCount, 2);
        expect(
          state.pendingEvent,
          const NoticesUiEvent.saveFailed(noticeId: 'n_001'),
        );
      },
    );

    test('markAllRead rolls back all notices if save fails', () async {
      when(
        () => mockRepository.getNotices(),
      ).thenAnswer((_) async => sampleNotices);
      when(
        () => mockRepository.markAllRead(),
      ).thenThrow(Exception('save_failed'));

      final container = createContainer();
      final vm = container.read(noticesViewModelProvider.notifier);
      await vm.loadNotices();

      await vm.onMarkAllRead();
      final state = container.read(noticesViewModelProvider);

      expect(state.unreadCount, 2);
      expect(
        state.pendingEvent,
        const NoticesUiEvent.saveFailed(isMarkAll: true),
      );
    });

    test('filter chips filter notices accurately', () async {
      when(
        () => mockRepository.getNotices(),
      ).thenAnswer((_) async => sampleNotices);

      final container = createContainer();
      final vm = container.read(noticesViewModelProvider.notifier);
      await vm.loadNotices();

      vm.onFilterSelected(NoticeFilter.unread);
      expect(
        container.read(noticesViewModelProvider).filteredNotices.length,
        2,
      );

      vm.onFilterSelected(NoticeFilter.exams);
      expect(
        container.read(noticesViewModelProvider).filteredNotices.single.id,
        'n_002',
      );
    });
  });
}

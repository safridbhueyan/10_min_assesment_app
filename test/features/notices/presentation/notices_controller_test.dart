import 'dart:async';

import 'package:assesment/features/notices/domain/entities/notice.dart';
import 'package:assesment/features/notices/domain/entities/notice_category.dart';
import 'package:assesment/features/notices/domain/entities/notice_filter.dart';
import 'package:assesment/features/notices/domain/failures/notice_failure.dart';
import 'package:assesment/features/notices/domain/repositories/notice_repository.dart';
import 'package:assesment/features/notices/presentation/providers/notices_controller.dart';
import 'package:assesment/features/notices/presentation/providers/notices_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository(this.notices);

  List<Notice> notices;
  bool failNextFetch = false;
  bool failNextSave = false;
  int markAsReadCalls = 0;
  Completer<void>? pendingSaveCompleter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (failNextFetch) {
      failNextFetch = false;
      throw const NoticeNetworkFailure();
    }
    return unreadOnly ? notices.where((n) => !n.isRead).toList() : notices;
  }

  @override
  Future<void> markAsRead(String id) async {
    markAsReadCalls++;
    if (pendingSaveCompleter != null) {
      await pendingSaveCompleter!.future;
    }
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeSaveFailure();
    }
    notices = notices
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeSaveFailure();
    }
    notices = notices
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    if (failNextSave) {
      failNextSave = false;
      throw const NoticeSaveFailure();
    }
    final count = notices.where((n) => !n.isRead).length;
    notices = notices.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetLocalReadState() async {}
}

List<Notice> _seedNotices() => const [
  Notice(
    id: 'n_1',
    category: NoticeCategory.classes,
    titleEn: 'Math rescheduled',
    titleBn: 'গণিত ক্লাস পরিবর্তন',
    bodyEn: 'Moved to 5 PM.',
    bodyBn: '৫টায় হবে।',
    publishedAt: '09:45:00',
    isRead: false,
  ),
  Notice(
    id: 'n_2',
    category: NoticeCategory.exams,
    titleEn: 'Exam routine',
    titleBn: 'পরীক্ষার রুটিন',
    bodyEn: 'Published today.',
    bodyBn: 'আজ প্রকাশিত হয়েছে।',
    publishedAt: '10:30:00',
    isRead: false,
  ),
  Notice(
    id: 'n_3',
    category: NoticeCategory.general,
    titleEn: 'Holiday',
    titleBn: 'ছুটি',
    bodyEn: 'Off on Monday.',
    bodyBn: 'সোমবার ছুটি।',
    publishedAt: '12:00:00',
    isRead: true,
  ),
];

void main() {
  test(
    'tapping unread notice expands it and optimistically marks read',
    () async {
      final repo = _FakeNoticeRepository(_seedNotices());
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(noticesControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await container.read(noticesControllerProvider.notifier).loadNotices();
      expect(container.read(noticesControllerProvider).unreadCount, 2);

      final firstNotice = container
          .read(noticesControllerProvider)
          .allNotices
          .first;
      container
          .read(noticesControllerProvider.notifier)
          .onNoticeTapped(firstNotice);

      final stateAfterTap = container.read(noticesControllerProvider);
      expect(stateAfterTap.expandedNoticeIds.contains('n_1'), isTrue);
      expect(stateAfterTap.unreadCount, 1);
    },
  );

  test(
    'failed mark-as-read rolls back to unread and emits retry feedback',
    () async {
      final repo = _FakeNoticeRepository(_seedNotices())..failNextSave = true;
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(noticesControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await container.read(noticesControllerProvider.notifier).loadNotices();
      await container
          .read(noticesControllerProvider.notifier)
          .markNoticeRead('n_1');

      final state = container.read(noticesControllerProvider);
      expect(state.allNotices.firstWhere((n) => n.id == 'n_1').isRead, isFalse);
      expect(state.unreadCount, 2);
      expect(state.feedbackEvent?.type, NoticeFeedbackType.saveReadFailed);
      expect(state.feedbackEvent?.noticeId, 'n_1');
    },
  );

  test(
    'failed mark-all-read rolls back all notices to previous read flags',
    () async {
      final repo = _FakeNoticeRepository(_seedNotices())..failNextSave = true;
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(noticesControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await container.read(noticesControllerProvider.notifier).loadNotices();
      await container.read(noticesControllerProvider.notifier).markAllAsRead();

      final state = container.read(noticesControllerProvider);
      expect(state.unreadCount, 2);
      expect(state.allNotices.firstWhere((n) => n.id == 'n_3').isRead, isTrue);
      expect(state.feedbackEvent?.type, NoticeFeedbackType.markAllReadFailed);
    },
  );

  test(
    'double-tap protection ignores concurrent markNoticeRead calls',
    () async {
      final completer = Completer<void>();
      final repo = _FakeNoticeRepository(_seedNotices())
        ..pendingSaveCompleter = completer;
      final container = ProviderContainer(
        overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
      );
      addTearDown(container.dispose);

      final sub = container.listen(noticesControllerProvider, (_, _) {});
      addTearDown(sub.close);

      await container.read(noticesControllerProvider.notifier).loadNotices();

      final firstCall = container
          .read(noticesControllerProvider.notifier)
          .markNoticeRead('n_1');
      final secondCall = container
          .read(noticesControllerProvider.notifier)
          .markNoticeRead('n_1');

      completer.complete();
      await Future.wait([firstCall, secondCall]);

      expect(repo.markAsReadCalls, 1);
    },
  );

  test('read and category filters narrow visible notices accurately', () async {
    final repo = _FakeNoticeRepository(_seedNotices());
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final sub = container.listen(noticesControllerProvider, (_, _) {});
    addTearDown(sub.close);

    await container.read(noticesControllerProvider.notifier).loadNotices();

    container
        .read(noticesControllerProvider.notifier)
        .selectReadFilter(NoticeReadFilter.unread);
    expect(
      container.read(noticesControllerProvider).filteredNotices,
      hasLength(2),
    );

    container
        .read(noticesControllerProvider.notifier)
        .toggleCategory(NoticeCategory.exams);
    final filtered = container.read(noticesControllerProvider).filteredNotices;
    expect(filtered, hasLength(1));
    expect(filtered.first.id, 'n_2');
  });
}

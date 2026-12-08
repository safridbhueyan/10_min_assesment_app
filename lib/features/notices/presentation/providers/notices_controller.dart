import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';
import '../../domain/entities/notice_filter.dart';
import '../../domain/repositories/notice_repository.dart';
import 'notices_state.dart';

part 'notices_controller.g.dart';

@riverpod
class NoticesController extends _$NoticesController {
  int _feedbackCounter = 0;

  @override
  NoticesState build() {
    Future<void>.microtask(() => loadNotices(showSkeleton: true));
    return const NoticesState();
  }

  NoticeRepository get _repository => ref.read(noticeRepositoryProvider);

  Future<void> loadNotices({bool showSkeleton = true}) async {
    if (showSkeleton) {
      state = state.copyWith(notices: const AsyncValue.loading());
    }

    try {
      final list = await _repository.fetchNotices();
      if (!ref.mounted) return;
      state = state.copyWith(notices: AsyncValue.data(list));
    } catch (error, stackTrace) {
      if (!ref.mounted) return;
      state = state.copyWith(notices: AsyncValue.error(error, stackTrace));
    }
  }

  Future<void> refresh() => loadNotices(showSkeleton: false);

  void selectReadFilter(NoticeReadFilter filter) {
    state = state.copyWith(
      readFilter: filter,
      expandedNoticeIds: const <String>{},
    );
  }

  void toggleCategory(NoticeCategory? category) {
    final next = state.selectedCategory == category ? null : category;
    state = state.copyWith(selectedCategory: next);
  }

  void selectAllChip() {
    state = state.copyWith(
      readFilter: NoticeReadFilter.all,
      selectedCategory: null,
    );
  }

  void onNoticeTapped(Notice notice) {
    final expanded = Set<String>.from(state.expandedNoticeIds);
    final isOpening = !expanded.contains(notice.id);
    if (isOpening) {
      expanded.add(notice.id);
    } else {
      expanded.remove(notice.id);
    }
    state = state.copyWith(expandedNoticeIds: expanded);

    if (isOpening && !notice.isRead) {
      markNoticeRead(notice.id);
    }
  }

  Future<void> markNoticeRead(
    String id, {
    bool showUndoFeedback = false,
  }) async {
    if (state.isMarkingAllRead || state.pendingNoticeIds.contains(id)) return;

    final currentList = state.notices.value;
    if (currentList == null) return;

    final index = currentList.indexWhere((n) => n.id == id);
    if (index == -1 || currentList[index].isRead) return;

    final updatedList = List<Notice>.from(currentList);
    updatedList[index] = currentList[index].copyWith(isRead: true);

    state = state.copyWith(
      notices: AsyncValue.data(updatedList),
      pendingNoticeIds: {...state.pendingNoticeIds, id},
    );

    try {
      await _repository.markAsRead(id);
      if (!ref.mounted) return;
      final nextPending = Set<String>.from(state.pendingNoticeIds)..remove(id);
      state = state.copyWith(
        pendingNoticeIds: nextPending,
        feedbackEvent: showUndoFeedback
            ? _nextEvent(NoticeFeedbackType.swipedRead, noticeId: id)
            : state.feedbackEvent,
      );
    } catch (_) {
      if (!ref.mounted) return;
      _rollbackSingle(id, previousIsRead: false);
      final nextPending = Set<String>.from(state.pendingNoticeIds)..remove(id);
      state = state.copyWith(
        pendingNoticeIds: nextPending,
        feedbackEvent: _nextEvent(
          NoticeFeedbackType.saveReadFailed,
          noticeId: id,
        ),
      );
    }
  }

  Future<void> markNoticeUnread(
    String id, {
    bool showUndoFeedback = false,
  }) async {
    if (state.isMarkingAllRead || state.pendingNoticeIds.contains(id)) return;

    final currentList = state.notices.value;
    if (currentList == null) return;

    final index = currentList.indexWhere((n) => n.id == id);
    if (index == -1 || !currentList[index].isRead) return;

    final updatedList = List<Notice>.from(currentList);
    updatedList[index] = currentList[index].copyWith(isRead: false);

    state = state.copyWith(
      notices: AsyncValue.data(updatedList),
      pendingNoticeIds: {...state.pendingNoticeIds, id},
    );

    try {
      await _repository.markAsUnread(id);
      if (!ref.mounted) return;
      final nextPending = Set<String>.from(state.pendingNoticeIds)..remove(id);
      state = state.copyWith(
        pendingNoticeIds: nextPending,
        feedbackEvent: showUndoFeedback
            ? _nextEvent(NoticeFeedbackType.swipedUnread, noticeId: id)
            : state.feedbackEvent,
      );
    } catch (_) {
      if (!ref.mounted) return;
      _rollbackSingle(id, previousIsRead: true);
      final nextPending = Set<String>.from(state.pendingNoticeIds)..remove(id);
      state = state.copyWith(
        pendingNoticeIds: nextPending,
        feedbackEvent: _nextEvent(
          NoticeFeedbackType.saveUnreadFailed,
          noticeId: id,
        ),
      );
    }
  }

  Future<void> markAllAsRead() async {
    if (state.isMarkingAllRead || state.unreadCount == 0) return;

    final currentList = state.notices.value;
    if (currentList == null) return;

    final previousReadState = {
      for (final notice in currentList) notice.id: notice.isRead,
    };

    final optimisticList = currentList
        .map((notice) => notice.copyWith(isRead: true))
        .toList();

    state = state.copyWith(
      notices: AsyncValue.data(optimisticList),
      isMarkingAllRead: true,
    );

    try {
      await _repository.markAllAsRead();
      if (!ref.mounted) return;
      state = state.copyWith(
        isMarkingAllRead: false,
        feedbackEvent: _nextEvent(NoticeFeedbackType.markedAllRead),
      );
    } catch (_) {
      if (!ref.mounted) return;
      final latestList = state.notices.value ?? currentList;
      final rolledBack = latestList
          .map(
            (notice) => notice.copyWith(
              isRead: previousReadState[notice.id] ?? notice.isRead,
            ),
          )
          .toList();
      state = state.copyWith(
        notices: AsyncValue.data(rolledBack),
        isMarkingAllRead: false,
        feedbackEvent: _nextEvent(NoticeFeedbackType.markAllReadFailed),
      );
    }
  }

  Future<void> resetLocalReadState() async {
    await _repository.resetLocalReadState();
    if (!ref.mounted) return;
    state = state.copyWith(
      expandedNoticeIds: const <String>{},
      feedbackEvent: _nextEvent(NoticeFeedbackType.resetDone),
    );
    await loadNotices(showSkeleton: true);
  }

  void clearFeedback() {
    state = state.copyWith(feedbackEvent: null);
  }

  void _rollbackSingle(String id, {required bool previousIsRead}) {
    final latestList = state.notices.value;
    if (latestList == null) return;
    final idx = latestList.indexWhere((n) => n.id == id);
    if (idx == -1) return;

    final rolledBack = List<Notice>.from(latestList);
    rolledBack[idx] = latestList[idx].copyWith(isRead: previousIsRead);
    state = state.copyWith(notices: AsyncValue.data(rolledBack));
  }

  NoticeFeedbackEvent _nextEvent(NoticeFeedbackType type, {String? noticeId}) {
    _feedbackCounter++;
    return NoticeFeedbackEvent(
      id: _feedbackCounter,
      type: type,
      noticeId: noticeId,
    );
  }
}

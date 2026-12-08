import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';
import '../../domain/entities/notice_filter.dart';

part 'notices_state.freezed.dart';

enum NoticeFeedbackType {
  saveReadFailed,
  saveUnreadFailed,
  markAllReadFailed,
  swipedRead,
  swipedUnread,
  markedAllRead,
  resetDone,
}

@freezed
abstract class NoticeFeedbackEvent with _$NoticeFeedbackEvent {
  const factory NoticeFeedbackEvent({
    required int id,
    required NoticeFeedbackType type,
    String? noticeId,
  }) = _NoticeFeedbackEvent;
}

@freezed
abstract class NoticesState with _$NoticesState {
  const NoticesState._();

  const factory NoticesState({
    @Default(AsyncValue<List<Notice>>.loading())
    AsyncValue<List<Notice>> notices,
    @Default(NoticeReadFilter.all) NoticeReadFilter readFilter,
    NoticeCategory? selectedCategory,
    @Default(<String>{}) Set<String> expandedNoticeIds,
    @Default(<String>{}) Set<String> pendingNoticeIds,
    @Default(false) bool isMarkingAllRead,
    NoticeFeedbackEvent? feedbackEvent,
  }) = _NoticesState;

  List<Notice> get allNotices => notices.value ?? const [];

  int get unreadCount => allNotices.where((n) => !n.isRead).length;

  bool get hasAnyNotices => allNotices.isNotEmpty;

  List<Notice> get filteredNotices {
    return allNotices.where((notice) {
      if (readFilter == NoticeReadFilter.unread) {
        final keepVisibleWhileReading = expandedNoticeIds.contains(notice.id);
        if (notice.isRead && !keepVisibleWhileReading) return false;
      }
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      return true;
    }).toList();
  }
}

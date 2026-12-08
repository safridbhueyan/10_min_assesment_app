import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/notice.dart';

part 'notice_repository.g.dart';

abstract interface class NoticeRepository {
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  Future<void> markAsRead(String id);

  Future<void> markAsUnread(String id);

  Future<int> markAllAsRead();

  Future<void> resetLocalReadState();
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope.',
  );
}

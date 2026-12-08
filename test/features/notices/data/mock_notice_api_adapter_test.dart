import 'package:assesment/core/debug/debug_fault_provider.dart';
import 'package:assesment/core/network/network_checker.dart';
import 'package:assesment/features/notices/data/datasources/mock_notice_api_adapter.dart';
import 'package:assesment/features/notices/data/datasources/notice_local_datasource.dart';
import 'package:assesment/features/notices/data/datasources/notice_remote_datasource.dart';
import 'package:assesment/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:assesment/features/notices/domain/failures/notice_failure.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNetworkChecker implements NetworkChecker {
  _FakeNetworkChecker({this.online = true});

  bool online;

  @override
  Future<bool> get hasConnection async => online;
}

const _sampleJson = '''
{
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Tomorrow's Math class moves from 4 PM to 5 PM.",
      "body_bn": "আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false
    },
    {
      "id": "n_002",
      "category": "general",
      "title_en": "Holiday notice",
      "title_bn": "ছুটির বিজ্ঞপ্তি",
      "body_en": "Classes will be off on Monday.",
      "body_bn": "সোমবার ক্লাস বন্ধ থাকবে।",
      "published_at": "11:59:59",
      "is_read": true
    }
  ]
}
''';

void main() {
  late SharedPreferences prefs;
  late ProviderContainer container;
  late _FakeNetworkChecker networkChecker;

  NoticeRepositoryImpl createRepository() {
    final local = NoticeLocalDataSource(prefs);
    final faultController = container.read(
      debugFaultControllerProvider.notifier,
    );
    final adapter = MockNoticeApiAdapter(
      localDataSource: local,
      networkChecker: networkChecker,
      debugFaultController: faultController,
      assetLoader: (_) async => _sampleJson,
      getDelay: Duration.zero,
      mutationDelay: Duration.zero,
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://mock.local'))
      ..httpClientAdapter = adapter;
    return NoticeRepositoryImpl(
      remoteDataSource: NoticeRemoteDataSource(dio),
      localDataSource: local,
      mockAdapter: adapter,
    );
  }

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    container = ProviderContainer();
    networkChecker = _FakeNetworkChecker(online: true);
  });

  tearDown(() {
    container.dispose();
  });

  test(
    'GET /notices and GET /notices?filter=unread return expected notices',
    () async {
      final repo = createRepository();

      final all = await repo.fetchNotices();
      expect(all, hasLength(2));

      final unread = await repo.fetchNotices(unreadOnly: true);
      expect(unread, hasLength(1));
      expect(unread.first.id, 'n_001');
    },
  );

  test(
    'POST /notices/{id}/read updates in-memory state and survives restart',
    () async {
      final repo = createRepository();

      await repo.markAsRead('n_001');
      final afterRead = await repo.fetchNotices();
      expect(afterRead.firstWhere((n) => n.id == 'n_001').isRead, isTrue);

      // Simulate app restart with a brand new adapter & repository reading SharedPreferences.
      final restartedRepo = createRepository();
      final afterRestart = await restartedRepo.fetchNotices();
      expect(afterRestart.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
    },
  );

  test('POST /notices/read-all marks every notice read', () async {
    final repo = createRepository();

    final updated = await repo.markAllAsRead();
    expect(updated, 1);

    final unread = await repo.fetchNotices(unreadOnly: true);
    expect(unread, isEmpty);
  });

  test(
    'Offline network throws NoticeNetworkFailure and recovers when back online',
    () async {
      final repo = createRepository();
      networkChecker.online = false;

      await expectLater(
        repo.fetchNotices(),
        throwsA(isA<NoticeNetworkFailure>()),
      );

      networkChecker.online = true;
      final notices = await repo.fetchNotices();
      expect(notices, hasLength(2));
    },
  );

  test('Debug fail-next-save-once fails once and then succeeds', () async {
    final repo = createRepository();
    container
        .read(debugFaultControllerProvider.notifier)
        .setFailNextSaveOnce(true);

    await expectLater(
      repo.markAsRead('n_001'),
      throwsA(isA<NoticeSaveFailure>()),
    );

    await repo.markAsRead('n_001');
    final notices = await repo.fetchNotices();
    expect(notices.firstWhere((n) => n.id == 'n_001').isRead, isTrue);
  });
}

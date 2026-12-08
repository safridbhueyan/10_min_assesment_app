import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/debug/debug_fault_provider.dart';
import '../../../../core/network/network_checker.dart';
import '../../../../core/storage/shared_preferences_provider.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_api_adapter.dart';
import '../datasources/notice_local_datasource.dart';
import '../datasources/notice_remote_datasource.dart';
import '../repositories/notice_repository_impl.dart';

part 'notice_data_providers.g.dart';

@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return NoticeLocalDataSource(prefs);
}

@Riverpod(keepAlive: true)
MockNoticeApiAdapter mockNoticeApiAdapter(Ref ref) {
  return MockNoticeApiAdapter(
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
    networkChecker: ref.watch(networkCheckerProvider),
    debugFaultController: ref.read(debugFaultControllerProvider.notifier),
  );
}

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.mockBaseUrl,
      responseType: ResponseType.json,
    ),
  );
  dio.httpClientAdapter = ref.watch(mockNoticeApiAdapterProvider);
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSource(ref.watch(noticesDioProvider));
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepositoryImpl(Ref ref) {
  return NoticeRepositoryImpl(
    remoteDataSource: ref.watch(noticeRemoteDataSourceProvider),
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
    mockAdapter: ref.watch(mockNoticeApiAdapterProvider),
  );
}

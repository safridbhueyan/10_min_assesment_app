import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/failures/notice_failure.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_api_adapter.dart';
import '../datasources/notice_local_datasource.dart';
import '../datasources/notice_remote_datasource.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required this._remoteDataSource,
    required this._localDataSource,
    required this._mockAdapter,
  });

  final NoticeRemoteDataSource _remoteDataSource;
  final NoticeLocalDataSource _localDataSource;
  final MockNoticeApiAdapter _mockAdapter;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    try {
      final dtos = await _remoteDataSource.fetchNotices(unreadOnly: unreadOnly);
      return dtos.map((dto) => dto.toDomain()).toList();
    } on DioException {
      throw const NoticeNetworkFailure();
    } catch (_) {
      throw const NoticeUnknownFailure();
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _remoteDataSource.markAsRead(id);
    } on DioException {
      throw const NoticeSaveFailure();
    } catch (_) {
      throw const NoticeSaveFailure();
    }
  }

  @override
  Future<void> markAsUnread(String id) async {
    try {
      await _remoteDataSource.markAsUnread(id);
    } on DioException {
      throw const NoticeSaveFailure();
    } catch (_) {
      throw const NoticeSaveFailure();
    }
  }

  @override
  Future<int> markAllAsRead() async {
    try {
      return await _remoteDataSource.markAllAsRead();
    } on DioException {
      throw const NoticeSaveFailure();
    } catch (_) {
      throw const NoticeSaveFailure();
    }
  }

  @override
  Future<void> resetLocalReadState() async {
    await _localDataSource.clearOverrides();
    _mockAdapter.resetInMemoryState();
  }
}

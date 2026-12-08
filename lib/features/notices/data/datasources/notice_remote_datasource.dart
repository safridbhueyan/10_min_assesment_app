import 'package:dio/dio.dart';

import '../models/notice_dto.dart';

class NoticeRemoteDataSource {
  NoticeRemoteDataSource(this._dio);

  final Dio _dio;

  Future<List<NoticeDto>> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );
    final data = response.data ?? const <String, dynamic>{};
    final list = (data['notices'] as List<dynamic>? ?? const [])
        .cast<Map<String, dynamic>>();
    return list.map(NoticeDto.fromJson).toList();
  }

  Future<void> markAsRead(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/read');
  }

  Future<void> markAsUnread(String id) async {
    await _dio.post<Map<String, dynamic>>('/notices/$id/unread');
  }

  Future<int> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    final data = response.data ?? const <String, dynamic>{};
    return (data['updated'] as num?)?.toInt() ?? 0;
  }
}

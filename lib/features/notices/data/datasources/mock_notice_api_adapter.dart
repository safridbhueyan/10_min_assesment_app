import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/debug/debug_fault_provider.dart';
import '../../../../core/network/network_checker.dart';
import 'notice_local_datasource.dart';

typedef AssetStringLoader = Future<String> Function(String path);

/// Dio [HttpClientAdapter] implementing the Notice 101 Mock API:
/// - GET  /notices
/// - GET  /notices?filter=unread
/// - POST /notices/{id}/read
/// - POST /notices/{id}/unread
/// - POST /notices/read-all
///
/// Keeps read flags in memory and hydrates them from local storage on first load.
class MockNoticeApiAdapter implements HttpClientAdapter {
  MockNoticeApiAdapter({
    required this._localDataSource,
    required this._networkChecker,
    required this._debugFaultController,
    AssetStringLoader? assetLoader,
    Duration? getDelay,
    Duration? mutationDelay,
  }) : _assetLoader = assetLoader ?? rootBundle.loadString,
       _getDelay = getDelay ?? AppConstants.mockGetDelay,
       _mutationDelay = mutationDelay ?? AppConstants.mockMutationDelay;

  final NoticeLocalDataSource _localDataSource;
  final NetworkChecker _networkChecker;
  final DebugFaultController _debugFaultController;
  final AssetStringLoader _assetLoader;
  final Duration _getDelay;
  final Duration _mutationDelay;

  List<Map<String, dynamic>>? _inMemoryNotices;

  /// Clears in-memory cache so the next GET re-seeds from the bundled JSON.
  void resetInMemoryState() {
    _inMemoryNotices = null;
  }

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) return _inMemoryNotices!;

    final rawJson = await _assetLoader(AppConstants.mockNoticesAssetPath);
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>? ?? [])
        .cast<Map<String, dynamic>>();
    final localOverrides = _localDataSource.loadReadOverrides();

    _inMemoryNotices = rawList.map((item) {
      final copy = Map<String, dynamic>.from(item);
      final id = copy['id'] as String;
      if (localOverrides.containsKey(id)) {
        copy['is_read'] = localOverrides[id];
      }
      return copy;
    }).toList();

    return _inMemoryNotices!;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options);
    }

    if (method == 'POST' && path == '/notices/read-all') {
      return _handleMarkAllRead(options);
    }

    final singleReadMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      return _handleSetRead(options, singleReadMatch.group(1)!, true);
    }

    final singleUnreadMatch = RegExp(r'^/notices/([^/]+)/unread$')
        .firstMatch(path);
    if (method == 'POST' && singleUnreadMatch != null) {
      return _handleSetRead(options, singleUnreadMatch.group(1)!, false);
    }

    return _jsonResponse({'error': 'Not found'}, statusCode: 404);
  }

  Future<ResponseBody> _handleGetNotices(RequestOptions options) async {
    await Future<void>.delayed(_getDelay);

    final online = await _networkChecker.hasConnection;
    if (!online || _debugFaultController.consumeLoadFailure()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Unable to reach mock notice service.',
      );
    }

    if (_debugFaultController.consumeForceEmpty()) {
      return _jsonResponse({
        'server_time': DateTime.now().toIso8601String(),
        'notices': <Map<String, dynamic>>[],
      });
    }

    final notices = await _ensureLoaded();
    final filter = options.queryParameters['filter'] as String?;

    // To verify the Empty State via code as described in the brief,
    // comment out the `filtered` assignment below and use `const []`:
    final filtered = filter == 'unread'
        ? notices.where((n) => n['is_read'] != true).toList()
        : notices;

    return _jsonResponse({
      'server_time': DateTime.now().toIso8601String(),
      'notices': filtered,
    });
  }

  Future<ResponseBody> _handleSetRead(
    RequestOptions options,
    String id,
    bool isRead,
  ) async {
    await Future<void>.delayed(_mutationDelay);

    final online = await _networkChecker.hasConnection;
    if (!online || _debugFaultController.consumeSaveFailure()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Save failed on mock notice service.',
      );
    }

    final notices = await _ensureLoaded();
    final index = notices.indexWhere((n) => n['id'] == id);
    if (index == -1) {
      return _jsonResponse({'error': 'Notice not found'}, statusCode: 404);
    }

    notices[index]['is_read'] = isRead;
    await _localDataSource.saveReadOverride(id, isRead);

    return _jsonResponse({'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleMarkAllRead(RequestOptions options) async {
    await Future<void>.delayed(_mutationDelay);

    final online = await _networkChecker.hasConnection;
    if (!online || _debugFaultController.consumeSaveFailure()) {
      throw DioException.connectionError(
        requestOptions: options,
        reason: 'Mark all read failed on mock notice service.',
      );
    }

    final notices = await _ensureLoaded();
    var updated = 0;
    final overrides = <String, bool>{};

    for (final notice in notices) {
      if (notice['is_read'] != true) {
        notice['is_read'] = true;
        updated++;
      }
      overrides[notice['id'] as String] = true;
    }

    await _localDataSource.saveAllReadOverrides(overrides);

    return _jsonResponse({'updated': updated});
  }

  ResponseBody _jsonResponse(
    Map<String, dynamic> body, {
    int statusCode = 200,
  }) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

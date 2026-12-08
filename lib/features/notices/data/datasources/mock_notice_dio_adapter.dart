import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../../../core/network/network_info.dart';
import 'local_read_state_source.dart';

class MockDebugSettings {
  bool failNextLoadOnce = false;
  bool failNextSaveOnce = false;
  bool useFastDelay = false;
  bool simulateEmptyResponse = false;

  Duration get responseDelay => useFastDelay
      ? const Duration(milliseconds: 500)
      : const Duration(seconds: 5);
}

class MockNoticeDioAdapter implements HttpClientAdapter {
  MockNoticeDioAdapter({
    required LocalReadStateSource localReadStateSource,
    required NetworkInfo networkInfo,
    MockDebugSettings? debugSettings,
  }) : _localReadStateSource = localReadStateSource,
       _networkInfo = networkInfo,
       debugSettings = debugSettings ?? MockDebugSettings();

  final LocalReadStateSource _localReadStateSource;
  final NetworkInfo _networkInfo;
  final MockDebugSettings debugSettings;

  List<Map<String, dynamic>>? _inMemoryNotices;

  Future<void> _ensureSeeded() async {
    if (_inMemoryNotices != null) return;
    final rawJson = await rootBundle.loadString('assets/mock/notices.json');
    final decoded = jsonDecode(rawJson) as Map<String, dynamic>;
    final rawList = (decoded['notices'] as List<dynamic>)
        .cast<Map<String, dynamic>>()
        .map((e) => Map<String, dynamic>.from(e))
        .toList();

    final overrides = _localReadStateSource.loadReadOverrides();
    for (final item in rawList) {
      final id = item['id'] as String;
      if (overrides.containsKey(id)) {
        item['is_read'] = overrides[id];
      }
    }
    _inMemoryNotices = rawList;
  }

  Future<void> resetInMemoryState() async {
    _inMemoryNotices = null;
    await _localReadStateSource.clearAll();
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await Future<void>.delayed(debugSettings.responseDelay);

    final connected = await _networkInfo.isConnected;
    if (!connected) {
      return _jsonResponse(statusCode: 503, body: {'message': 'offline'});
    }

    await _ensureSeeded();
    final path = options.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') {
      if (debugSettings.failNextLoadOnce) {
        debugSettings.failNextLoadOnce = false;
        return _jsonResponse(
          statusCode: 500,
          body: {'message': 'simulated_load_failure'},
        );
      }

      if (debugSettings.simulateEmptyResponse) {
        return _jsonResponse(
          statusCode: 200,
          body: {
            'server_time': DateTime.now().toIso8601String(),
            'notices': <Map<String, dynamic>>[],
          },
        );
      }

      final filter = options.queryParameters['filter'];
      final items = _inMemoryNotices!;
      final filtered = filter == 'unread'
          ? items.where((n) => n['is_read'] == false).toList()
          : items;

      return _jsonResponse(
        statusCode: 200,
        body: {
          'server_time': DateTime.now().toIso8601String(),
          'notices': filtered,
        },
      );
    }

    if (method == 'POST' && path == '/notices/read-all') {
      if (debugSettings.failNextSaveOnce) {
        debugSettings.failNextSaveOnce = false;
        return _jsonResponse(
          statusCode: 500,
          body: {'message': 'simulated_save_failure'},
        );
      }

      var updatedCount = 0;
      for (final item in _inMemoryNotices!) {
        if (item['is_read'] == false) {
          item['is_read'] = true;
          updatedCount++;
        }
      }
      await _localReadStateSource.saveAllRead(
        _inMemoryNotices!.map((e) => e['id'] as String),
      );
      return _jsonResponse(statusCode: 200, body: {'updated': updatedCount});
    }

    final singleReadMatch = RegExp(r'^/notices/([^/]+)/read$').firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      if (debugSettings.failNextSaveOnce) {
        debugSettings.failNextSaveOnce = false;
        return _jsonResponse(
          statusCode: 500,
          body: {'message': 'simulated_save_failure'},
        );
      }

      final id = singleReadMatch.group(1)!;
      final index = _inMemoryNotices!.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse(statusCode: 404, body: {'message': 'not_found'});
      }
      _inMemoryNotices![index]['is_read'] = true;
      await _localReadStateSource.saveReadState(id, isRead: true);
      return _jsonResponse(statusCode: 200, body: {'id': id, 'is_read': true});
    }

    final singleUnreadMatch = RegExp(
      r'^/notices/([^/]+)/unread$',
    ).firstMatch(path);
    if (method == 'POST' && singleUnreadMatch != null) {
      if (debugSettings.failNextSaveOnce) {
        debugSettings.failNextSaveOnce = false;
        return _jsonResponse(
          statusCode: 500,
          body: {'message': 'simulated_save_failure'},
        );
      }

      final id = singleUnreadMatch.group(1)!;
      final index = _inMemoryNotices!.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return _jsonResponse(statusCode: 404, body: {'message': 'not_found'});
      }
      _inMemoryNotices![index]['is_read'] = false;
      await _localReadStateSource.saveReadState(id, isRead: false);
      return _jsonResponse(statusCode: 200, body: {'id': id, 'is_read': false});
    }

    return _jsonResponse(statusCode: 404, body: {'message': 'unknown_route'});
  }

  ResponseBody _jsonResponse({
    required int statusCode,
    required Map<String, dynamic> body,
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

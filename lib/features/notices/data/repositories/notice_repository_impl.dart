import 'package:dio/dio.dart';

import '../../domain/entities/notice.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_dio_adapter.dart';
import '../models/notice_dto.dart';

class NoticeRepositoryException implements Exception {
  const NoticeRepositoryException(this.code);
  final String code;
}

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required Dio dio,
    required MockNoticeDioAdapter mockAdapter,
  }) : _dio = dio,
       _mockAdapter = mockAdapter;

  final Dio _dio;
  final MockNoticeDioAdapter _mockAdapter;

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '/notices',
        queryParameters: unreadOnly ? {'filter': 'unread'} : null,
      );
      final dto = NoticesResponseDto.fromJson(response.data!);
      return dto.notices.map((e) => e.toDomain()).toList();
    } on DioException {
      throw const NoticeRepositoryException('load_failed');
    }
  }

  @override
  Future<void> markAsRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    } on DioException {
      throw const NoticeRepositoryException('save_failed');
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data?['updated'] as int?) ?? 0;
    } on DioException {
      throw const NoticeRepositoryException('save_failed');
    }
  }

  @override
  Future<void> setReadState(String id, {required bool isRead}) async {
    final endpoint = isRead ? '/notices/$id/read' : '/notices/$id/unread';
    try {
      await _dio.post<Map<String, dynamic>>(endpoint);
    } on DioException {
      throw const NoticeRepositoryException('save_failed');
    }
  }

  @override
  Future<void> resetLocalReadState() => _mockAdapter.resetInMemoryState();
}

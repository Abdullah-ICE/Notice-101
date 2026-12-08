import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/network/network_info.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/local_read_state_source.dart';
import '../datasources/mock_notice_dio_adapter.dart';
import 'notice_repository_impl.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final networkInfoProvider = Provider<NetworkInfo>(
  (ref) => ConnectivityNetworkInfo(),
);

final mockDebugSettingsProvider = Provider<MockDebugSettings>(
  (ref) => MockDebugSettings(),
);

final mockNoticeDioAdapterProvider = Provider<MockNoticeDioAdapter>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  final networkInfo = ref.watch(networkInfoProvider);
  final debugSettings = ref.watch(mockDebugSettingsProvider);

  return MockNoticeDioAdapter(
    localReadStateSource: LocalReadStateSource(prefs),
    networkInfo: networkInfo,
    debugSettings: debugSettings,
  );
});

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(BaseOptions(baseUrl: 'https://mock.notice101.local'));
  dio.httpClientAdapter = ref.watch(mockNoticeDioAdapterProvider);
  return dio;
});

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  return NoticeRepositoryImpl(
    dio: ref.watch(dioProvider),
    mockAdapter: ref.watch(mockNoticeDioAdapterProvider),
  );
});

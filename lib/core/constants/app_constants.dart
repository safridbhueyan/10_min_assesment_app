abstract final class AppConstants {
  static const String mockNoticesAssetPath = 'assets/mock/notices.json';
  static const String translationsPath = 'assets/translations';

  static const Duration mockGetDelay = Duration(seconds: 5);

  static const Duration mockMutationDelay = Duration(milliseconds: 500);

  static const String readStateStorageKey = 'notice_101_read_state_v1';
  static const String themeModeStorageKey = 'notice_101_theme_mode_v1';

  static const String mockBaseUrl = 'https://mock.notice101.local';
}

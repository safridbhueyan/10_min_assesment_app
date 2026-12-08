abstract final class AppConstants {
  static const String mockNoticesAssetPath = 'assets/mock/notices.json';
  static const String translationsPath = 'assets/translations';

  /// 5-second delay for GET requests so skeleton loading is clearly visible.
  static const Duration mockGetDelay = Duration(seconds: 5);

  /// Short delay for POST mutations so optimistic UI and rollback are observable.
  static const Duration mockMutationDelay = Duration(milliseconds: 500);

  static const String readStateStorageKey = 'notice_101_read_state_v1';
  static const String themeModeStorageKey = 'notice_101_theme_mode_v1';

  static const String mockBaseUrl = 'https://mock.notice101.local';
}

enum NoticeCategory {
  classes('classes', 'category_classes'),
  exams('exams', 'category_exams'),
  general('general', 'category_general');

  const NoticeCategory(this.apiValue, this.localizationKey);

  final String apiValue;
  final String localizationKey;

  static NoticeCategory fromApiValue(String value) {
    return NoticeCategory.values.firstWhere(
      (category) => category.apiValue == value.toLowerCase(),
      orElse: () => NoticeCategory.general,
    );
  }
}

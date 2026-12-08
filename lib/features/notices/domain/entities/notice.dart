import 'package:freezed_annotation/freezed_annotation.dart';

import 'notice_category.dart';

part 'notice.freezed.dart';

@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
    String? attachmentLabelEn,
    String? attachmentLabelBn,
  }) = _Notice;

  String titleForLocale(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  String bodyForLocale(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  bool get hasAttachment =>
      attachmentUrl != null && attachmentUrl!.trim().isNotEmpty;

  String attachmentLabelForLocale(String languageCode) {
    if (languageCode == 'bn') {
      return attachmentLabelBn ?? attachmentLabelEn ?? attachmentUrl ?? '';
    }
    return attachmentLabelEn ?? attachmentLabelBn ?? attachmentUrl ?? '';
  }
}

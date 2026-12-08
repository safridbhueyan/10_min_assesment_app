import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../../domain/entities/notice_category.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isPending,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isPending;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;
    final languageCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        return false;
      },
      background: _SwipeBackground(
        alignment: Alignment.centerLeft,
        icon: isUnread
            ? Icons.mark_email_read_rounded
            : Icons.mark_email_unread_rounded,
        label: isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
      ),
      secondaryBackground: _SwipeBackground(
        alignment: Alignment.centerRight,
        icon: isUnread
            ? Icons.mark_email_read_rounded
            : Icons.mark_email_unread_rounded,
        label: isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isUnread ? colors.surface : colors.surfaceRead,
          borderRadius: BorderRadius.circular(spacing.cardRadius),
          border: Border.all(
            color: isUnread ? colors.borderUnread : colors.borderRead,
            width: isUnread ? 1.25 : 1,
          ),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.cardRadius),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            child: Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      _CategoryIconBox(
                        category: notice.category,
                        isUnread: isUnread,
                      ),
                      SizedBox(width: spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (isUnread)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: 6,
                                      right: spacing.xs + 2,
                                    ),
                                    child: Container(
                                      width: 7,
                                      height: 7,
                                      decoration: BoxDecoration(
                                        color: colors.primary,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                  ),
                                Expanded(
                                  child: Text(
                                    notice.titleForLocale(languageCode),
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: isUnread
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                      color: isUnread
                                          ? colors.ink
                                          : colors.inkMuted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: spacing.xs),
                            Text(
                              '${_formatPublishedTime(notice.publishedAt)} · ${notice.category.localizationKey.tr()}',
                              style: textTheme.bodySmall?.copyWith(
                                color: isUnread
                                    ? colors.inkMuted
                                    : colors.inkMuted.withValues(alpha: 0.78),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: spacing.sm),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (isUnread)
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: spacing.sm,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: colors.primarySoft,
                                borderRadius: BorderRadius.circular(
                                  spacing.chipRadius,
                                ),
                              ),
                              child: Text(
                                'new_badge'.tr(),
                                style: TextStyle(
                                  color: colors.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          if (isPending)
                            Padding(
                              padding: EdgeInsets.only(top: spacing.xs),
                              child: SizedBox(
                                width: 14,
                                height: 14,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: colors.primary,
                                ),
                              ),
                            )
                          else
                            Padding(
                              padding: EdgeInsets.only(
                                top: isUnread ? spacing.xs : 0,
                              ),
                              child: AnimatedRotation(
                                turns: isExpanded ? 0.5 : 0,
                                duration: const Duration(milliseconds: 200),
                                child: Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 20,
                                  color: colors.inkMuted,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                  AnimatedCrossFade(
                    firstChild: const SizedBox.shrink(),
                    secondChild: Padding(
                      padding: EdgeInsets.only(top: spacing.md),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Divider(),
                          SizedBox(height: spacing.md),
                          Text(
                            notice.bodyForLocale(languageCode),
                            style: textTheme.bodyMedium?.copyWith(
                              color: colors.ink,
                            ),
                          ),
                          if (notice.hasAttachment) ...[
                            SizedBox(height: spacing.md),
                            ActionChip(
                              avatar: Icon(
                                Icons.attach_file_rounded,
                                size: 16,
                                color: colors.primary,
                              ),
                              label: Text(
                                notice.attachmentLabelForLocale(languageCode),
                                style: TextStyle(
                                  color: colors.primary,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              backgroundColor: colors.primarySoft,
                              side: BorderSide(color: colors.borderUnread),
                              shape: const StadiumBorder(),
                              onPressed: () => onAttachmentTap(
                                notice.attachmentLabelForLocale(languageCode),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    crossFadeState: isExpanded
                        ? CrossFadeState.showSecond
                        : CrossFadeState.showFirst,
                    duration: const Duration(milliseconds: 220),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _formatPublishedTime(String rawTime) {
    final parts = rawTime.split(':');
    if (parts.length < 2) return rawTime;
    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) return rawTime;

    final suffix = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
    final paddedMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$paddedMinute $suffix';
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    final icon = switch (category) {
      NoticeCategory.exams => Icons.campaign_rounded,
      NoticeCategory.classes => Icons.videocam_rounded,
      NoticeCategory.general => Icons.description_rounded,
    };

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: isUnread
            ? colors.primarySoft
            : colors.borderRead.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(spacing.iconBoxRadius),
      ),
      child: Icon(
        icon,
        size: 22,
        color: isUnread
            ? colors.primary
            : colors.inkMuted.withValues(alpha: 0.7),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.icon,
    required this.label,
  });

  final Alignment alignment;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.lg),
      decoration: BoxDecoration(
        color: colors.primarySoft,
        borderRadius: BorderRadius.circular(spacing.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: colors.primary, size: 20),
          SizedBox(width: spacing.sm),
          Text(
            label,
            style: TextStyle(
              color: colors.primary,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

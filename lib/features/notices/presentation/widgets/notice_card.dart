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

    final borderColor = isExpanded
        ? colors.primary.withValues(alpha: 0.55)
        : (isUnread ? colors.borderUnread : colors.borderRead);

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
          color: isUnread || isExpanded ? colors.surface : colors.surfaceRead,
          borderRadius: BorderRadius.circular(spacing.cardRadius),
          border: Border.all(
            color: borderColor,
            width: isUnread || isExpanded ? 1.25 : 1,
          ),
          boxShadow: isUnread || isExpanded
              ? [
                  BoxShadow(
                    color: colors.cardShadow,
                    blurRadius: isExpanded ? 16 : 10,
                    offset: Offset(0, isExpanded ? 6 : 3),
                  ),
                ]
              : const [],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(spacing.cardRadius),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(spacing.cardRadius),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      width: isUnread ? 4 : 0,
                      color: colors.primary,
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.all(spacing.md + 2),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        notice.titleForLocale(languageCode),
                                        style: textTheme.titleMedium?.copyWith(
                                          fontWeight: isUnread
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                          color: isUnread
                                              ? colors.ink
                                              : colors.inkMuted,
                                          letterSpacing: -0.15,
                                        ),
                                      ),
                                      SizedBox(height: spacing.xs + 2),
                                      Wrap(
                                        spacing: spacing.sm,
                                        runSpacing: spacing.xs,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                Icons.schedule_rounded,
                                                size: 13,
                                                color: colors.inkMuted
                                                    .withValues(alpha: 0.78),
                                              ),
                                              SizedBox(width: spacing.xs),
                                              Text(
                                                _formatPublishedTime(
                                                  notice.publishedAt,
                                                ),
                                                style: textTheme.bodySmall
                                                    ?.copyWith(
                                                      fontSize: 12.5,
                                                      color: isUnread
                                                          ? colors.inkMuted
                                                          : colors.inkMuted
                                                                .withValues(
                                                                  alpha: 0.75,
                                                                ),
                                                    ),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 7,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: isUnread
                                                  ? colors.bodyPanel
                                                  : colors.borderRead
                                                        .withValues(
                                                          alpha: 0.55,
                                                        ),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              notice.category.localizationKey
                                                  .tr(),
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: isUnread
                                                    ? colors.inkMuted
                                                    : colors.inkMuted
                                                          .withValues(
                                                            alpha: 0.72,
                                                          ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: spacing.sm),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    if (isUnread)
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: spacing.sm + 1,
                                          vertical: 3.5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: colors.primarySoft,
                                          borderRadius: BorderRadius.circular(
                                            spacing.chipRadius,
                                          ),
                                          border: Border.all(
                                            color: colors.borderUnread,
                                            width: 0.8,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 6,
                                              height: 6,
                                              decoration: BoxDecoration(
                                                color: colors.primary,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              'new_badge'.tr(),
                                              style: TextStyle(
                                                color: colors.primary,
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (isPending)
                                      Padding(
                                        padding: EdgeInsets.only(
                                          top: spacing.xs,
                                        ),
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
                                          duration: const Duration(
                                            milliseconds: 200,
                                          ),
                                          child: Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            size: 20,
                                            color: isExpanded
                                                ? colors.primary
                                                : colors.inkMuted.withValues(
                                                    alpha: 0.7,
                                                  ),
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
                                child: Container(
                                  width: double.infinity,
                                  padding: EdgeInsets.all(spacing.md),
                                  decoration: BoxDecoration(
                                    color: colors.bodyPanel,
                                    borderRadius: BorderRadius.circular(
                                      spacing.iconBoxRadius,
                                    ),
                                    border: Border.all(
                                      color: colors.borderRead,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        notice.bodyForLocale(languageCode),
                                        style: textTheme.bodyMedium?.copyWith(
                                          color: colors.ink,
                                          height: 1.55,
                                        ),
                                      ),
                                      if (notice.hasAttachment) ...[
                                        SizedBox(height: spacing.md),
                                        Material(
                                          color: colors.surface,
                                          shape: StadiumBorder(
                                            side: BorderSide(
                                              color: colors.borderUnread,
                                            ),
                                          ),
                                          child: InkWell(
                                            onTap: () => onAttachmentTap(
                                              notice.attachmentLabelForLocale(
                                                languageCode,
                                              ),
                                            ),
                                            customBorder: const StadiumBorder(),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: spacing.md,
                                                vertical: spacing.sm - 1,
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    Icons.attach_file_rounded,
                                                    size: 16,
                                                    color: colors.primary,
                                                  ),
                                                  SizedBox(
                                                    width: spacing.xs + 2,
                                                  ),
                                                  Flexible(
                                                    child: Text(
                                                      notice
                                                          .attachmentLabelForLocale(
                                                            languageCode,
                                                          ),
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                      style: TextStyle(
                                                        color: colors.primary,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    width: spacing.xs + 2,
                                                  ),
                                                  Icon(
                                                    Icons.open_in_new_rounded,
                                                    size: 14,
                                                    color: colors.primary
                                                        .withValues(alpha: 0.8),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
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
                  ],
                ),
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
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        gradient: isUnread
            ? LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colors.primarySoft, colors.primaryGradientEnd],
              )
            : null,
        color: isUnread ? null : colors.borderRead.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(spacing.iconBoxRadius),
      ),
      child: Icon(
        icon,
        size: 22,
        color: isUnread
            ? colors.primary
            : colors.inkMuted.withValues(alpha: 0.65),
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
        border: Border.all(color: colors.borderUnread),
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

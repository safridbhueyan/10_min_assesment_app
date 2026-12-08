import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice_category.dart';
import '../../domain/entities/notice_filter.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.readFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onSelectAll,
    required this.onSelectUnread,
    required this.onToggleCategory,
  });

  final NoticeReadFilter readFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final VoidCallback onSelectAll;
  final VoidCallback onSelectUnread;
  final ValueChanged<NoticeCategory> onToggleCategory;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;
    final isAllSelected =
        readFilter == NoticeReadFilter.all && selectedCategory == null;
    final isUnreadSelected = readFilter == NoticeReadFilter.unread;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      padding: EdgeInsets.fromLTRB(
        spacing.lg,
        spacing.xs,
        spacing.lg,
        spacing.md,
      ),
      child: Row(
        children: [
          _FilterPill(
            label: 'filter_all'.tr(),
            selected: isAllSelected,
            onTap: onSelectAll,
          ),
          SizedBox(width: spacing.sm),
          _FilterPill(
            label: 'filter_unread'.tr(),
            selected: isUnreadSelected,
            badgeCount: unreadCount > 0 ? unreadCount : null,
            onTap: onSelectUnread,
          ),
          for (final category in [
            NoticeCategory.exams,
            NoticeCategory.classes,
            NoticeCategory.general,
          ]) ...[
            SizedBox(width: spacing.sm),
            _FilterPill(
              label: category.localizationKey.tr(),
              icon: _iconForCategory(category),
              selected: selectedCategory == category,
              onTap: () => onToggleCategory(category),
            ),
          ],
        ],
      ),
    );
  }

  IconData _iconForCategory(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => Icons.campaign_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.description_outlined,
    };
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    this.badgeCount,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: selected ? colors.primary : colors.surface,
        borderRadius: BorderRadius.circular(spacing.chipRadius),
        border: Border.all(
          color: selected ? colors.primary : colors.borderUnread,
          width: 1,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: colors.primary.withValues(alpha: 0.24),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ]
            : const [],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(spacing.chipRadius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(spacing.chipRadius),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: spacing.md + 2,
              vertical: spacing.sm,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 15,
                    color: selected ? Colors.white : colors.inkMuted,
                  ),
                  SizedBox(width: spacing.xs + 1),
                ],
                Text(
                  label,
                  style: TextStyle(
                    color: selected ? Colors.white : colors.ink,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.1,
                  ),
                ),
                if (badgeCount != null) ...[
                  SizedBox(width: spacing.xs + 2),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 1.5,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? Colors.white.withValues(alpha: 0.24)
                          : colors.primarySoft,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: TextStyle(
                        color: selected ? Colors.white : colors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

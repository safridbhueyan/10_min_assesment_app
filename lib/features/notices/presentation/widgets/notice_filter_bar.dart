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

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.lg,
        spacing.xs,
        spacing.lg,
        spacing.sm,
      ),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          _FilterPill(
            label: 'filter_all'.tr(),
            selected: isAllSelected,
            onTap: onSelectAll,
          ),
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
          ])
            _FilterPill(
              label: category.localizationKey.tr(),
              selected: selectedCategory == category,
              onTap: () => onToggleCategory(category),
            ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Material(
      color: selected ? colors.primary : colors.surface,
      shape: StadiumBorder(
        side: BorderSide(
          color: selected ? colors.primary : colors.borderUnread,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md,
            vertical: spacing.sm - 1,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: selected ? Colors.white : colors.ink,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (badgeCount != null) ...[
                SizedBox(width: spacing.xs + 2),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.22)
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
    );
  }
}

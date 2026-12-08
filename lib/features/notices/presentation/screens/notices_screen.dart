import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_fault_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/theme_mode_provider.dart';
import '../../domain/entities/notice_filter.dart';
import '../providers/notices_controller.dart';
import '../providers/notices_state.dart';
import '../widgets/debug_fault_sheet.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_empty_view.dart';
import '../widgets/notice_error_view.dart';
import '../widgets/notice_filter_bar.dart';
import '../widgets/notice_skeleton_list.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<NoticeFeedbackEvent?>(
      noticesControllerProvider.select((state) => state.feedbackEvent),
      (previous, next) {
        if (next == null || previous?.id == next.id) return;
        _showFeedbackSnackBar(context, ref, next);
        ref.read(noticesControllerProvider.notifier).clearFeedback();
      },
    );

    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final faultState = ref.watch(debugFaultControllerProvider);
    final hasArmedFault =
        faultState.failNextLoadOnce ||
        faultState.failNextSaveOnce ||
        faultState.forceEmptyOnce;

    final colors = context.appColors;
    final spacing = context.appSpacing;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBangla = context.locale.languageCode == 'bn';
    final canMarkAllRead =
        state.notices.hasValue &&
        state.unreadCount > 0 &&
        !state.isMarkingAllRead;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 64,
        titleSpacing: spacing.lg,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('app_title'.tr()),
            if (state.notices.hasValue && state.unreadCount > 0) ...[
              SizedBox(width: spacing.sm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.sm + 1,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: colors.primarySoft,
                  borderRadius: BorderRadius.circular(spacing.chipRadius),
                  border: Border.all(color: colors.borderUnread, width: 0.8),
                ),
                child: Text(
                  '${state.unreadCount}',
                  style: TextStyle(
                    color: colors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          _HeaderIconChip(
            tooltip: 'language_toggle_tooltip'.tr(),
            onTap: () {
              final nextLocale = isBangla
                  ? const Locale('en')
                  : const Locale('bn');
              context.setLocale(nextLocale);
            },
            child: Text(
              isBangla ? 'lang_en_short'.tr() : 'lang_bn_short'.tr(),
              style: TextStyle(
                color: colors.ink,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: spacing.sm),
          _HeaderIconChip(
            tooltip: 'theme_toggle_tooltip'.tr(),
            onTap: () => ref
                .read(appThemeModeProvider.notifier)
                .toggle(Theme.of(context).brightness),
            child: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              size: 18,
              color: colors.inkMuted,
            ),
          ),
          SizedBox(width: spacing.sm),
          _HeaderIconChip(
            tooltip: 'debug_tooltip'.tr(),
            isHighlighted: hasArmedFault,
            onTap: () => _openDebugSheet(context),
            child: Badge(
              isLabelVisible: hasArmedFault,
              backgroundColor: colors.danger,
              child: Icon(
                Icons.tune_rounded,
                size: 18,
                color: hasArmedFault ? colors.primary : colors.inkMuted,
              ),
            ),
          ),
          SizedBox(width: spacing.lg),
        ],
      ),
      body: SafeArea(
        child: state.notices.when(
          loading: () => const NoticeSkeletonList(),
          error: (_, _) => NoticeErrorView(
            onRetry: () => controller.loadNotices(showSkeleton: true),
          ),
          data: (allNotices) {
            if (allNotices.isEmpty) {
              return RefreshIndicator(
                color: colors.primary,
                onRefresh: controller.refresh,
                child: NoticeEmptyView(
                  title: 'empty_title'.tr(),
                  subtitle: 'empty_subtitle'.tr(),
                ),
              );
            }

            final filtered = state.filteredNotices;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _UnreadSummaryBar(
                  unreadCount: state.unreadCount,
                  canMarkAllRead: canMarkAllRead,
                  isMarkingAllRead: state.isMarkingAllRead,
                  onMarkAllRead: controller.markAllAsRead,
                ),
                NoticeFilterBar(
                  readFilter: state.readFilter,
                  selectedCategory: state.selectedCategory,
                  unreadCount: state.unreadCount,
                  onSelectAll: controller.selectAllChip,
                  onSelectUnread: () =>
                      controller.selectReadFilter(NoticeReadFilter.unread),
                  onToggleCategory: controller.toggleCategory,
                ),
                Expanded(
                  child: RefreshIndicator(
                    color: colors.primary,
                    onRefresh: controller.refresh,
                    child: filtered.isEmpty
                        ? _buildFilteredEmptyView(state)
                        : ListView.separated(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.fromLTRB(
                              spacing.lg,
                              spacing.xs,
                              spacing.lg,
                              spacing.xl,
                            ),
                            itemCount: filtered.length,
                            separatorBuilder: (_, _) =>
                                SizedBox(height: spacing.md),
                            itemBuilder: (context, index) {
                              final notice = filtered[index];
                              return NoticeCard(
                                notice: notice,
                                isExpanded: state.expandedNoticeIds.contains(
                                  notice.id,
                                ),
                                isPending: state.pendingNoticeIds.contains(
                                  notice.id,
                                ),
                                onTap: () => controller.onNoticeTapped(notice),
                                onSwipeToggleRead: () {
                                  if (notice.isRead) {
                                    controller.markNoticeUnread(
                                      notice.id,
                                      showUndoFeedback: true,
                                    );
                                  } else {
                                    controller.markNoticeRead(
                                      notice.id,
                                      showUndoFeedback: true,
                                    );
                                  }
                                },
                                onAttachmentTap: (label) {
                                  ScaffoldMessenger.of(context)
                                    ..hideCurrentSnackBar()
                                    ..showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          'attachment_opened'.tr(
                                            namedArgs: {'label': label},
                                          ),
                                        ),
                                      ),
                                    );
                                },
                              );
                            },
                          ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilteredEmptyView(NoticesState state) {
    if (state.readFilter == NoticeReadFilter.unread) {
      return NoticeEmptyView(
        title: 'empty_unread_title'.tr(),
        subtitle: 'empty_unread_subtitle'.tr(),
        icon: Icons.check_circle_outline_rounded,
      );
    }

    return NoticeEmptyView(
      title: 'empty_category_title'.tr(),
      subtitle: 'empty_category_subtitle'.tr(),
    );
  }

  void _openDebugSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: context.appColors.background,
      builder: (_) => const DebugFaultSheet(),
    );
  }

  void _showFeedbackSnackBar(
    BuildContext context,
    WidgetRef ref,
    NoticeFeedbackEvent event,
  ) {
    final controller = ref.read(noticesControllerProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    final SnackBar snackBar = switch (event.type) {
      NoticeFeedbackType.saveReadFailed => SnackBar(
        content: Text('save_failed_single'.tr()),
        action: event.noticeId != null
            ? SnackBarAction(
                label: 'retry'.tr().toUpperCase(),
                onPressed: () => controller.markNoticeRead(event.noticeId!),
              )
            : null,
      ),
      NoticeFeedbackType.saveUnreadFailed => SnackBar(
        content: Text('save_failed_unread'.tr()),
        action: event.noticeId != null
            ? SnackBarAction(
                label: 'retry'.tr().toUpperCase(),
                onPressed: () => controller.markNoticeUnread(event.noticeId!),
              )
            : null,
      ),
      NoticeFeedbackType.markAllReadFailed => SnackBar(
        content: Text('save_failed_all'.tr()),
        action: SnackBarAction(
          label: 'retry'.tr().toUpperCase(),
          onPressed: controller.markAllAsRead,
        ),
      ),
      NoticeFeedbackType.swipedRead => SnackBar(
        content: Text('marked_read_toast'.tr()),
        action: event.noticeId != null
            ? SnackBarAction(
                label: 'undo'.tr().toUpperCase(),
                onPressed: () => controller.markNoticeUnread(event.noticeId!),
              )
            : null,
      ),
      NoticeFeedbackType.swipedUnread => SnackBar(
        content: Text('marked_unread_toast'.tr()),
        action: event.noticeId != null
            ? SnackBarAction(
                label: 'undo'.tr().toUpperCase(),
                onPressed: () => controller.markNoticeRead(event.noticeId!),
              )
            : null,
      ),
      NoticeFeedbackType.markedAllRead => SnackBar(
        content: Text('marked_all_read_toast'.tr()),
      ),
      NoticeFeedbackType.resetDone => SnackBar(
        content: Text('debug_reset_read_state_done'.tr()),
      ),
    };

    messenger.showSnackBar(snackBar);
  }
}

class _HeaderIconChip extends StatelessWidget {
  const _HeaderIconChip({
    required this.tooltip,
    required this.onTap,
    required this.child,
    this.isHighlighted = false,
  });

  final String tooltip;
  final VoidCallback onTap;
  final Widget child;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Tooltip(
      message: tooltip,
      child: Material(
        color: isHighlighted ? colors.primarySoft : colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: isHighlighted ? colors.primary : colors.borderRead,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(width: 36, height: 36, child: Center(child: child)),
        ),
      ),
    );
  }
}

class _UnreadSummaryBar extends StatelessWidget {
  const _UnreadSummaryBar({
    required this.unreadCount,
    required this.canMarkAllRead,
    required this.isMarkingAllRead,
    required this.onMarkAllRead,
  });

  final int unreadCount;
  final bool canMarkAllRead;
  final bool isMarkingAllRead;
  final VoidCallback onMarkAllRead;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final hasUnread = unreadCount > 0;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.lg,
        spacing.xs,
        spacing.lg,
        spacing.sm,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: spacing.md + 2,
          vertical: spacing.sm + 2,
        ),
        decoration: BoxDecoration(
          gradient: hasUnread
              ? LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [colors.primarySoft, colors.surface],
                )
              : null,
          color: hasUnread ? null : colors.surface,
          borderRadius: BorderRadius.circular(spacing.iconBoxRadius + 2),
          border: Border.all(
            color: hasUnread ? colors.borderUnread : colors.borderRead,
          ),
        ),
        child: Row(
          children: [
            Icon(
              hasUnread
                  ? Icons.notifications_active_rounded
                  : Icons.check_circle_rounded,
              size: 18,
              color: hasUnread ? colors.primary : colors.inkMuted,
            ),
            SizedBox(width: spacing.sm),
            Expanded(
              child: Text(
                hasUnread
                    ? 'unread_badge'.tr(namedArgs: {'count': '$unreadCount'})
                    : 'empty_unread_title'.tr(),
                style: TextStyle(
                  color: hasUnread ? colors.ink : colors.inkMuted,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (hasUnread)
              Material(
                color: colors.surface,
                shape: StadiumBorder(
                  side: BorderSide(color: colors.borderUnread),
                ),
                child: InkWell(
                  onTap: canMarkAllRead ? onMarkAllRead : null,
                  customBorder: const StadiumBorder(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: spacing.md,
                      vertical: spacing.xs + 2,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (isMarkingAllRead)
                          SizedBox(
                            width: 13,
                            height: 13,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: colors.primary,
                            ),
                          )
                        else
                          Icon(
                            Icons.done_all_rounded,
                            size: 15,
                            color: colors.primary,
                          ),
                        SizedBox(width: spacing.xs + 2),
                        Text(
                          'mark_all_read'.tr(),
                          style: TextStyle(
                            color: colors.primary,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

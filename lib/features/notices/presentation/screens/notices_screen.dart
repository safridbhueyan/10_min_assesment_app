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
        titleSpacing: spacing.lg,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('app_title'.tr()),
            if (state.notices.hasValue && state.unreadCount > 0) ...[
              SizedBox(width: spacing.sm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.sm,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: colors.primarySoft,
                  borderRadius: BorderRadius.circular(spacing.chipRadius),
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
          if (state.notices.hasValue && state.hasAnyNotices)
            TextButton(
              onPressed: canMarkAllRead ? controller.markAllAsRead : null,
              child: Text(
                'mark_all_read'.tr(),
                style: TextStyle(
                  color: canMarkAllRead ? colors.primary : colors.inkMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          IconButton(
            tooltip: 'language_toggle_tooltip'.tr(),
            onPressed: () {
              final nextLocale = isBangla
                  ? const Locale('en')
                  : const Locale('bn');
              context.setLocale(nextLocale);
            },
            icon: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                border: Border.all(color: colors.borderUnread),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                isBangla ? 'lang_en_short'.tr() : 'lang_bn_short'.tr(),
                style: TextStyle(
                  color: colors.ink,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: 'theme_toggle_tooltip'.tr(),
            onPressed: () => ref
                .read(appThemeModeProvider.notifier)
                .toggle(Theme.of(context).brightness),
            icon: Icon(
              isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              size: 20,
              color: colors.inkMuted,
            ),
          ),
          IconButton(
            tooltip: 'debug_tooltip'.tr(),
            onPressed: () => _openDebugSheet(context),
            icon: Badge(
              isLabelVisible: hasArmedFault,
              backgroundColor: colors.danger,
              child: Icon(
                Icons.tune_rounded,
                size: 20,
                color: hasArmedFault ? colors.primary : colors.inkMuted,
              ),
            ),
          ),
          SizedBox(width: spacing.xs),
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

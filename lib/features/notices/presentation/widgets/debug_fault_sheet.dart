import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_fault_provider.dart';
import '../../../../core/theme/app_theme.dart';
import '../providers/notices_controller.dart';

class DebugFaultSheet extends ConsumerWidget {
  const DebugFaultSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final faultState = ref.watch(debugFaultControllerProvider);
    final faultNotifier = ref.read(debugFaultControllerProvider.notifier);
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          spacing.lg,
          spacing.xs,
          spacing.lg,
          spacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: colors.primarySoft,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.tune_rounded,
                    size: 20,
                    color: colors.primary,
                  ),
                ),
                SizedBox(width: spacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('debug_title'.tr(), style: textTheme.titleLarge),
                      SizedBox(height: spacing.xs / 2),
                      Text('debug_subtitle'.tr(), style: textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: spacing.lg),
            Material(
              color: colors.surface,
              clipBehavior: Clip.antiAlias,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(spacing.cardRadius),
                side: BorderSide(color: colors.borderRead),
              ),
              child: Column(
                children: [
                  SwitchListTile.adaptive(
                    activeTrackColor: colors.primary,
                    title: Text(
                      'debug_fail_next_load'.tr(),
                      style: textTheme.titleMedium?.copyWith(fontSize: 15),
                    ),
                    subtitle: Text(
                      'debug_fail_next_load_desc'.tr(),
                      style: textTheme.bodySmall,
                    ),
                    value: faultState.failNextLoadOnce,
                    onChanged: faultNotifier.setFailNextLoadOnce,
                  ),
                  const Divider(),
                  SwitchListTile.adaptive(
                    activeTrackColor: colors.primary,
                    title: Text(
                      'debug_fail_next_save'.tr(),
                      style: textTheme.titleMedium?.copyWith(fontSize: 15),
                    ),
                    subtitle: Text(
                      'debug_fail_next_save_desc'.tr(),
                      style: textTheme.bodySmall,
                    ),
                    value: faultState.failNextSaveOnce,
                    onChanged: faultNotifier.setFailNextSaveOnce,
                  ),
                  const Divider(),
                  SwitchListTile.adaptive(
                    activeTrackColor: colors.primary,
                    title: Text(
                      'debug_force_empty'.tr(),
                      style: textTheme.titleMedium?.copyWith(fontSize: 15),
                    ),
                    subtitle: Text(
                      'debug_force_empty_desc'.tr(),
                      style: textTheme.bodySmall,
                    ),
                    value: faultState.forceEmptyOnce,
                    onChanged: faultNotifier.setForceEmptyOnce,
                  ),
                ],
              ),
            ),
            SizedBox(height: spacing.lg),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.ink,
                  side: BorderSide(color: colors.borderUnread),
                  padding: EdgeInsets.symmetric(vertical: spacing.md),
                  shape: const StadiumBorder(),
                ),
                icon: const Icon(Icons.restore_rounded, size: 18),
                label: Text('debug_reset_read_state'.tr()),
                onPressed: () {
                  Navigator.of(context).pop();
                  ref
                      .read(noticesControllerProvider.notifier)
                      .resetLocalReadState();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

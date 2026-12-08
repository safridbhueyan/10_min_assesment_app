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
          spacing.sm,
          spacing.lg,
          spacing.xl,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('debug_title'.tr(), style: textTheme.titleLarge),
            SizedBox(height: spacing.xs),
            Text('debug_subtitle'.tr(), style: textTheme.bodySmall),
            SizedBox(height: spacing.md),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colors.primary,
              title: Text('debug_fail_next_load'.tr()),
              subtitle: Text('debug_fail_next_load_desc'.tr()),
              value: faultState.failNextLoadOnce,
              onChanged: faultNotifier.setFailNextLoadOnce,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colors.primary,
              title: Text('debug_fail_next_save'.tr()),
              subtitle: Text('debug_fail_next_save_desc'.tr()),
              value: faultState.failNextSaveOnce,
              onChanged: faultNotifier.setFailNextSaveOnce,
            ),
            SwitchListTile.adaptive(
              contentPadding: EdgeInsets.zero,
              activeTrackColor: colors.primary,
              title: Text('debug_force_empty'.tr()),
              subtitle: Text('debug_force_empty_desc'.tr()),
              value: faultState.forceEmptyOnce,
              onChanged: faultNotifier.setForceEmptyOnce,
            ),
            SizedBox(height: spacing.md),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.restore_rounded),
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

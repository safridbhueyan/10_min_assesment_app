import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(spacing.md),
              decoration: BoxDecoration(
                color: colors.dangerSoft.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: colors.dangerSoft,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.danger.withValues(alpha: 0.2),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.warning_amber_rounded,
                  size: 36,
                  color: colors.danger,
                ),
              ),
            ),
            SizedBox(height: spacing.lg),
            Text(
              'error_title'.tr(),
              textAlign: TextAlign.center,
              style: textTheme.titleLarge,
            ),
            SizedBox(height: spacing.sm),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 270),
              child: Text(
                'error_subtitle'.tr(),
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(height: 1.5),
              ),
            ),
            SizedBox(height: spacing.xl),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text('retry'.tr()),
            ),
          ],
        ),
      ),
    );
  }
}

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
              width: 88,
              height: 88,
              decoration: BoxDecoration(
                color: colors.dangerSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.warning_amber_rounded,
                size: 40,
                color: colors.danger,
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
              constraints: const BoxConstraints(maxWidth: 260),
              child: Text(
                'error_subtitle'.tr(),
                textAlign: TextAlign.center,
                style: textTheme.bodySmall,
              ),
            ),
            SizedBox(height: spacing.xl),
            FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
          ],
        ),
      ),
    );
  }
}

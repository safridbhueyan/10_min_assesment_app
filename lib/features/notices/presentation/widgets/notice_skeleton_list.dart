import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final fillColor = Color.lerp(
          colors.skeletonBase,
          colors.skeletonHighlight,
          _controller.value,
        )!;

        return ListView.separated(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.lg,
            vertical: spacing.md,
          ),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: spacing.md),
          itemBuilder: (context, _) =>
              _SkeletonRow(fillColor: fillColor, spacing: spacing),
        );
      },
    );
  }
}

class _SkeletonRow extends StatelessWidget {
  const _SkeletonRow({required this.fillColor, required this.spacing});

  final Color fillColor;
  final dynamic spacing;

  @override
  Widget build(BuildContext context) {
    final appSpacing = context.appSpacing;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: appSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: BorderRadius.circular(appSpacing.iconBoxRadius),
            ),
          ),
          SizedBox(width: appSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: 0.88,
                  child: Container(
                    height: 14,
                    decoration: BoxDecoration(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(appSpacing.sm),
                    ),
                  ),
                ),
                SizedBox(height: appSpacing.sm),
                FractionallySizedBox(
                  widthFactor: 0.56,
                  child: Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(appSpacing.sm),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

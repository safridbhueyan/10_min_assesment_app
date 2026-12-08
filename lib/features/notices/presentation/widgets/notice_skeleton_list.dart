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
        final t = Curves.easeInOut.transform(_controller.value);
        final fillColor = Color.lerp(
          colors.skeletonBase,
          colors.skeletonHighlight,
          t,
        )!;

        return ListView.separated(
          padding: EdgeInsets.fromLTRB(
            spacing.lg,
            spacing.md,
            spacing.lg,
            spacing.xl,
          ),
          physics: const NeverScrollableScrollPhysics(),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: spacing.md),
          itemBuilder: (context, index) => _SkeletonCard(
            fillColor: fillColor,
            titleWidthFactor: index.isEven ? 0.84 : 0.72,
            subtitleWidthFactor: index.isEven ? 0.52 : 0.44,
          ),
        );
      },
    );
  }
}

class _SkeletonCard extends StatelessWidget {
  const _SkeletonCard({
    required this.fillColor,
    required this.titleWidthFactor,
    required this.subtitleWidthFactor,
  });

  final Color fillColor;
  final double titleWidthFactor;
  final double subtitleWidthFactor;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final spacing = context.appSpacing;

    return Container(
      padding: EdgeInsets.all(spacing.md + 2),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(spacing.cardRadius),
        border: Border.all(color: colors.borderRead),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: BorderRadius.circular(spacing.iconBoxRadius),
            ),
          ),
          SizedBox(width: spacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FractionallySizedBox(
                  widthFactor: titleWidthFactor,
                  child: Container(
                    height: 14,
                    decoration: BoxDecoration(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(spacing.sm),
                    ),
                  ),
                ),
                SizedBox(height: spacing.sm),
                FractionallySizedBox(
                  widthFactor: subtitleWidthFactor,
                  child: Container(
                    height: 11,
                    decoration: BoxDecoration(
                      color: fillColor,
                      borderRadius: BorderRadius.circular(spacing.sm),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: spacing.sm),
          Container(
            width: 42,
            height: 22,
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: BorderRadius.circular(spacing.chipRadius),
            ),
          ),
        ],
      ),
    );
  }
}

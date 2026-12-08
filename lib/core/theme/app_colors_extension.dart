import 'package:flutter/material.dart';

@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.primary,
    required this.primarySoft,
    required this.primaryGradientEnd,
    required this.ink,
    required this.inkMuted,
    required this.danger,
    required this.dangerSoft,
    required this.surface,
    required this.surfaceRead,
    required this.bodyPanel,
    required this.background,
    required this.borderUnread,
    required this.borderRead,
    required this.cardShadow,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.snackbarAction,
  });

  final Color primary;
  final Color primarySoft;
  final Color primaryGradientEnd;
  final Color ink;
  final Color inkMuted;
  final Color danger;
  final Color dangerSoft;
  final Color surface;
  final Color surfaceRead;
  final Color bodyPanel;
  final Color background;
  final Color borderUnread;
  final Color borderRead;
  final Color cardShadow;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color snackbarAction;

  static const light = AppColorsExtension(
    primary: Color(0xFF0891B2),
    primarySoft: Color(0xFFE6F6FA),
    primaryGradientEnd: Color(0xFFCCEEF7),
    ink: Color(0xFF0F2530),
    inkMuted: Color(0xFF5F7285),
    danger: Color(0xFFE5484D),
    dangerSoft: Color(0xFFFDECEC),
    surface: Color(0xFFFFFFFF),
    surfaceRead: Color(0xFFF6F9FB),
    bodyPanel: Color(0xFFF1F9FB),
    background: Color(0xFFF1F6F9),
    borderUnread: Color(0xFFBFE2EC),
    borderRead: Color(0xFFE2ECF0),
    cardShadow: Color(0x140F2530),
    skeletonBase: Color(0xFFDCE5EB),
    skeletonHighlight: Color(0xFFF0F5F8),
    snackbarBg: Color(0xFF0F2530),
    snackbarFg: Color(0xFFFFFFFF),
    snackbarAction: Color(0xFFF59E0B),
  );

  static const dark = AppColorsExtension(
    primary: Color(0xFF22B8CF),
    primarySoft: Color(0xFF123440),
    primaryGradientEnd: Color(0xFF194858),
    ink: Color(0xFFF1F5F9),
    inkMuted: Color(0xFF94A3B8),
    danger: Color(0xFFF06569),
    dangerSoft: Color(0xFF3A1A1D),
    surface: Color(0xFF132632),
    surfaceRead: Color(0xFF0D1A22),
    bodyPanel: Color(0xFF0E202B),
    background: Color(0xFF071117),
    borderUnread: Color(0xFF215366),
    borderRead: Color(0xFF182A35),
    cardShadow: Color(0x38000000),
    skeletonBase: Color(0xFF1A2D38),
    skeletonHighlight: Color(0xFF264050),
    snackbarBg: Color(0xFF1E323E),
    snackbarFg: Color(0xFFF8FAFC),
    snackbarAction: Color(0xFFFBBF24),
  );

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? primarySoft,
    Color? primaryGradientEnd,
    Color? ink,
    Color? inkMuted,
    Color? danger,
    Color? dangerSoft,
    Color? surface,
    Color? surfaceRead,
    Color? bodyPanel,
    Color? background,
    Color? borderUnread,
    Color? borderRead,
    Color? cardShadow,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBg,
    Color? snackbarFg,
    Color? snackbarAction,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      primaryGradientEnd: primaryGradientEnd ?? this.primaryGradientEnd,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      surface: surface ?? this.surface,
      surfaceRead: surfaceRead ?? this.surfaceRead,
      bodyPanel: bodyPanel ?? this.bodyPanel,
      background: background ?? this.background,
      borderUnread: borderUnread ?? this.borderUnread,
      borderRead: borderRead ?? this.borderRead,
      cardShadow: cardShadow ?? this.cardShadow,
      skeletonBase: skeletonBase ?? this.skeletonBase,
      skeletonHighlight: skeletonHighlight ?? this.skeletonHighlight,
      snackbarBg: snackbarBg ?? this.snackbarBg,
      snackbarFg: snackbarFg ?? this.snackbarFg,
      snackbarAction: snackbarAction ?? this.snackbarAction,
    );
  }

  @override
  AppColorsExtension lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      primary: Color.lerp(primary, other.primary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      primaryGradientEnd: Color.lerp(
        primaryGradientEnd,
        other.primaryGradientEnd,
        t,
      )!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRead: Color.lerp(surfaceRead, other.surfaceRead, t)!,
      bodyPanel: Color.lerp(bodyPanel, other.bodyPanel, t)!,
      background: Color.lerp(background, other.background, t)!,
      borderUnread: Color.lerp(borderUnread, other.borderUnread, t)!,
      borderRead: Color.lerp(borderRead, other.borderRead, t)!,
      cardShadow: Color.lerp(cardShadow, other.cardShadow, t)!,
      skeletonBase: Color.lerp(skeletonBase, other.skeletonBase, t)!,
      skeletonHighlight: Color.lerp(
        skeletonHighlight,
        other.skeletonHighlight,
        t,
      )!,
      snackbarBg: Color.lerp(snackbarBg, other.snackbarBg, t)!,
      snackbarFg: Color.lerp(snackbarFg, other.snackbarFg, t)!,
      snackbarAction: Color.lerp(snackbarAction, other.snackbarAction, t)!,
    );
  }
}

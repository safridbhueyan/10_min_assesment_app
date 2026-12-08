import 'package:flutter/material.dart';

@immutable
class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.primary,
    required this.primarySoft,
    required this.ink,
    required this.inkMuted,
    required this.danger,
    required this.dangerSoft,
    required this.surface,
    required this.surfaceRead,
    required this.background,
    required this.borderUnread,
    required this.borderRead,
    required this.skeletonBase,
    required this.skeletonHighlight,
    required this.snackbarBg,
    required this.snackbarFg,
    required this.snackbarAction,
  });

  final Color primary;
  final Color primarySoft;
  final Color ink;
  final Color inkMuted;
  final Color danger;
  final Color dangerSoft;
  final Color surface;
  final Color surfaceRead;
  final Color background;
  final Color borderUnread;
  final Color borderRead;
  final Color skeletonBase;
  final Color skeletonHighlight;
  final Color snackbarBg;
  final Color snackbarFg;
  final Color snackbarAction;

  static const light = AppColorsExtension(
    primary: Color(0xFF0891B2),
    primarySoft: Color(0xFFE6F6FA),
    ink: Color(0xFF0F2530),
    inkMuted: Color(0xFF64748B),
    danger: Color(0xFFE5484D),
    dangerSoft: Color(0xFFFDECEC),
    surface: Color(0xFFFFFFFF),
    surfaceRead: Color(0xFFF8FAFC),
    background: Color(0xFFF4F8FA),
    borderUnread: Color(0xFFC7E4EC),
    borderRead: Color(0xFFE6EEF2),
    skeletonBase: Color(0xFFDCE4EA),
    skeletonHighlight: Color(0xFFEEF4F8),
    snackbarBg: Color(0xFF0F2530),
    snackbarFg: Color(0xFFFFFFFF),
    snackbarAction: Color(0xFFF59E0B),
  );

  static const dark = AppColorsExtension(
    primary: Color(0xFF22B8CF),
    primarySoft: Color(0xFF123440),
    ink: Color(0xFFF1F5F9),
    inkMuted: Color(0xFF94A3B8),
    danger: Color(0xFFF06569),
    dangerSoft: Color(0xFF3A1A1D),
    surface: Color(0xFF12232D),
    surfaceRead: Color(0xFF0E1B23),
    background: Color(0xFF091319),
    borderUnread: Color(0xFF1F4B5C),
    borderRead: Color(0xFF1A2D38),
    skeletonBase: Color(0xFF1C2F3A),
    skeletonHighlight: Color(0xFF284252),
    snackbarBg: Color(0xFF1E323E),
    snackbarFg: Color(0xFFF8FAFC),
    snackbarAction: Color(0xFFFBBF24),
  );

  @override
  AppColorsExtension copyWith({
    Color? primary,
    Color? primarySoft,
    Color? ink,
    Color? inkMuted,
    Color? danger,
    Color? dangerSoft,
    Color? surface,
    Color? surfaceRead,
    Color? background,
    Color? borderUnread,
    Color? borderRead,
    Color? skeletonBase,
    Color? skeletonHighlight,
    Color? snackbarBg,
    Color? snackbarFg,
    Color? snackbarAction,
  }) {
    return AppColorsExtension(
      primary: primary ?? this.primary,
      primarySoft: primarySoft ?? this.primarySoft,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      danger: danger ?? this.danger,
      dangerSoft: dangerSoft ?? this.dangerSoft,
      surface: surface ?? this.surface,
      surfaceRead: surfaceRead ?? this.surfaceRead,
      background: background ?? this.background,
      borderUnread: borderUnread ?? this.borderUnread,
      borderRead: borderRead ?? this.borderRead,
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
      ink: Color.lerp(ink, other.ink, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceRead: Color.lerp(surfaceRead, other.surfaceRead, t)!,
      background: Color.lerp(background, other.background, t)!,
      borderUnread: Color.lerp(borderUnread, other.borderUnread, t)!,
      borderRead: Color.lerp(borderRead, other.borderRead, t)!,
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

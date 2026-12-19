import 'package:material_ui/material_ui.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.primarySoft,
    required this.background,
    required this.surface,
    required this.imageBackground,
    required this.text,
    required this.textMuted,
    required this.iconMuted,
    required this.border,
    required this.divider,
    required this.danger,
    required this.dangerSoft,
    required this.heart,
    required this.tagBlueBg,
    required this.tagBlueText,
  });

  // Same in both modes
  static const brandGreen = Color(0xFF1E5B45);
  static const promoDark = Color(0xFF1B4A39);
  static const promoButton = Color(0xFF0F2F24);
  static const onPrimaryMuted = Color(0xFFCFE6DC);
  static const accentOrange = Color(0xFFF2A541);
  static const star = Color(0xFFF5A524);
  static const khqrRed = Color(0xFFE1251B);
  static const cardNavy = Color(0xFF1F3B73);

  final Color primary;
  final Color onPrimary;
  final Color primarySoft;
  final Color background;
  final Color surface;
  final Color imageBackground;
  final Color text;
  final Color textMuted;
  final Color iconMuted;
  final Color border;
  final Color divider;
  final Color danger;
  final Color dangerSoft;
  final Color heart;
  final Color tagBlueBg;
  final Color tagBlueText;

  static const light = AppColors(
    primary: Color(0xFF1E5B45),
    onPrimary: Color(0xFFFFFFFF),
    primarySoft: Color(0xFFE4EFEA),
    background: Color(0xFFF4F5F4),
    surface: Color(0xFFFFFFFF),
    imageBackground: Color(0xFFF7F6F3),
    text: Color(0xFF17201C),
    textMuted: Color(0xFF5E6A65),
    iconMuted: Color(0xFF8A9593),
    border: Color(0xFFC9D3CE),
    divider: Color(0xFFEEF1EF),
    danger: Color(0xFFC2362F),
    dangerSoft: Color(0xFFFBE9E8),
    heart: Color(0xFFD6336C),
    tagBlueBg: Color(0xFFE3EEFA),
    tagBlueText: Color(0xFF1F5A9E),
  );

  /// Warm charcoal "ink" dark mode with an emerald accent.
  static const dark = AppColors(
    primary: Color(0xFF3DAA7A), // emerald: buttons, prices, active states
    onPrimary: Color(0xFF0E1A14), // near-black text on emerald buttons
    primarySoft: Color(0xFF1D2E25), // active nav pill, soft chips
    background: Color(0xFF121211), // warm near-black, not blue
    surface: Color(0xFF1C1C1A), // cards and sheets
    imageBackground: Color(
      0xFFEDEBE6,
    ), // product photos stay light, slightly dimmed
    text: Color(0xFFF3F2EE), // warm off-white
    textMuted: Color(0xFFA9A79F),
    iconMuted: Color(0xFF7D7B74),
    border: Color(0xFF34332F),
    divider: Color(0xFF262624),
    danger: Color(0xFFF2766B),
    dangerSoft: Color(0xFF3A2220),
    heart: Color(0xFFF06A9A),
    tagBlueBg: Color(0xFF1E2836),
    tagBlueText: Color(0xFF8FB8E8),
  );

  @override
  AppColors copyWith({
    Color? primary,
    Color? onPrimary,
    Color? primarySoft,
    Color? background,
    Color? surface,
    Color? imageBackground,
    Color? text,
    Color? textMuted,
    Color? iconMuted,
    Color? border,
    Color? divider,
    Color? danger,
    Color? dangerSoft,
    Color? heart,
    Color? tagBlueBg,
    Color? tagBlueText,
  }) => AppColors(
    primary: primary ?? this.primary,
    onPrimary: onPrimary ?? this.onPrimary,
    primarySoft: primarySoft ?? this.primarySoft,
    background: background ?? this.background,
    surface: surface ?? this.surface,
    imageBackground: imageBackground ?? this.imageBackground,
    text: text ?? this.text,
    textMuted: textMuted ?? this.textMuted,
    iconMuted: iconMuted ?? this.iconMuted,
    border: border ?? this.border,
    divider: divider ?? this.divider,
    danger: danger ?? this.danger,
    dangerSoft: dangerSoft ?? this.dangerSoft,
    heart: heart ?? this.heart,
    tagBlueBg: tagBlueBg ?? this.tagBlueBg,
    tagBlueText: tagBlueText ?? this.tagBlueText,
  );

  @override
  AppColors lerp(AppColors? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppColors(
      primary: l(primary, other.primary),
      onPrimary: l(onPrimary, other.onPrimary),
      primarySoft: l(primarySoft, other.primarySoft),
      background: l(background, other.background),
      surface: l(surface, other.surface),
      imageBackground: l(imageBackground, other.imageBackground),
      text: l(text, other.text),
      textMuted: l(textMuted, other.textMuted),
      iconMuted: l(iconMuted, other.iconMuted),
      border: l(border, other.border),
      divider: l(divider, other.divider),
      danger: l(danger, other.danger),
      dangerSoft: l(dangerSoft, other.dangerSoft),
      heart: l(heart, other.heart),
      tagBlueBg: l(tagBlueBg, other.tagBlueBg),
      tagBlueText: l(tagBlueText, other.tagBlueText),
    );
  }
}

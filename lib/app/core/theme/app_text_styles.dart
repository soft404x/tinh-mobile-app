import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Type scale from the design. Font: Plus Jakarta Sans 500/700/800,
/// with Noto Sans Khmer as fallback for Khmer text.
/// Styles carry no color; use `context.text.xxx` to get them in the current mode's colors.
abstract class AppTextStyles {
  static const _family = 'PlusJakartaSans';
  static const _fallback = ['NotoSansKhmer'];

  static const _base = TextStyle(
    fontFamily: _family,
    fontFamilyFallback: _fallback,
  );

  static final headline = _base.copyWith(
    fontSize: 30,
    height: 1.2,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.6,
  );
  static final titleLarge = _base.copyWith(
    fontSize: 24,
    height: 1.25,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.24,
  );
  static final title = _base.copyWith(
    fontSize: 18,
    height: 1.3,
    fontWeight: FontWeight.w700,
  );
  static final body = _base.copyWith(
    fontSize: 15,
    height: 1.5,
    fontWeight: FontWeight.w500,
  );
  static final label = _base.copyWith(
    fontSize: 14,
    height: 1.35,
    fontWeight: FontWeight.w700,
  );
  static final labelRegular = _base.copyWith(
    fontSize: 14,
    height: 1.35,
    fontWeight: FontWeight.w500,
  );
  static final itemTitle = _base.copyWith(
    fontSize: 15,
    height: 1.3,
    fontWeight: FontWeight.w700,
  );
  static final caption = _base.copyWith(
    fontSize: 12,
    height: 1.35,
    fontWeight: FontWeight.w500,
  );
  static final captionBold = _base.copyWith(
    fontSize: 11,
    height: 1.3,
    fontWeight: FontWeight.w700,
  );
  static final tag = _base.copyWith(
    fontSize: 10,
    height: 1.3,
    fontWeight: FontWeight.w700,
    letterSpacing: 0.2,
  );
  static final price = _base.copyWith(
    fontSize: 16,
    height: 1.25,
    fontWeight: FontWeight.w800,
  );
  static final priceLarge = _base.copyWith(
    fontSize: 24,
    height: 1.25,
    fontWeight: FontWeight.w800,
  );
  static final button = _base.copyWith(
    fontSize: 16,
    height: 1.2,
    fontWeight: FontWeight.w700,
  );
}

/// Text styles already colored for light or dark mode.
class AppText {
  AppText(this._c);
  final AppColors _c;

  TextStyle get headline => AppTextStyles.headline.copyWith(color: _c.text);
  TextStyle get titleLarge => AppTextStyles.titleLarge.copyWith(color: _c.text);
  TextStyle get title => AppTextStyles.title.copyWith(color: _c.text);
  TextStyle get body => AppTextStyles.body.copyWith(color: _c.text);
  TextStyle get bodyMuted => AppTextStyles.body.copyWith(color: _c.textMuted);
  TextStyle get label => AppTextStyles.label.copyWith(color: _c.text);
  TextStyle get labelMuted =>
      AppTextStyles.labelRegular.copyWith(color: _c.textMuted);
  TextStyle get itemTitle => AppTextStyles.itemTitle.copyWith(color: _c.text);
  TextStyle get caption => AppTextStyles.caption.copyWith(color: _c.textMuted);
  TextStyle get captionBold =>
      AppTextStyles.captionBold.copyWith(color: _c.textMuted);
  TextStyle get tag => AppTextStyles.tag.copyWith(color: _c.tagBlueText);
  TextStyle get price => AppTextStyles.price.copyWith(color: _c.text);
  TextStyle get priceLarge =>
      AppTextStyles.priceLarge.copyWith(color: _c.primary);
  TextStyle get button => AppTextStyles.button.copyWith(color: _c.onPrimary);
}

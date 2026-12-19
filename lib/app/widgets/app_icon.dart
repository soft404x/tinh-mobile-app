import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/extensions/context_theme_x.dart';

/// Names of the SVG files in assets/icons/ui/.
abstract class AppIcons {
  static const back = 'back',
      bell = 'bell',
      box = 'box',
      card = 'card',
      cart = 'cart';
  static const chat = 'chat',
      check = 'check',
      chevron = 'chev',
      clock = 'clock',
      close = 'close';
  static const edit = 'edit',
      eye = 'eye',
      eyeOff = 'eye-off',
      filter = 'filter',
      globe = 'globe';
  static const heart = 'heart',
      heartFilled = 'heart-filled',
      help = 'help',
      home = 'home',
      homeFilled = 'home-filled';
  static const logout = 'logout',
      minus = 'minus',
      phone = 'phone',
      pin = 'pin',
      plus = 'plus';
  static const scan = 'scan',
      search = 'search',
      send = 'send',
      sparkle = 'sparkle',
      star = 'star-filled';
  static const trash = 'trash', truck = 'truck', user = 'user';
}

/// Draws one of the design's stroke icons in any color.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.name, {
    super.key,
    this.size = 22,
    this.color,
    this.keepOriginalColors = false,
  });

  final String name;
  final double size;
  final Color? color;

  /// true for multi-color icons such as [AppIcons.star].
  final bool keepOriginalColors;

  @override
  Widget build(BuildContext context) {
    final c = color ?? IconTheme.of(context).color ?? context.colors.text;
    return SvgPicture.asset(
      'assets/icons/ui/$name.svg',
      width: size,
      height: size,
      colorFilter: keepOriginalColors
          ? null
          : ColorFilter.mode(c, BlendMode.srcIn),
      excludeFromSemantics: true,
    );
  }
}

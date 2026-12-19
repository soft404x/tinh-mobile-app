import 'package:material_ui/material_ui.dart';

abstract class AppSpacing {
  /// 20px
  static const screen = 20.0;

  /// 4px
  static const xs = 4.0;

  /// 8px
  static const s = 8.0;

  /// 12px
  static const m = 12.0;

  /// 16px
  static const l = 16.0;

  /// 20px
  static const xl = 20.0;

  /// 24px
  static const xxl = 24.0;

  /// (112px) Space to leave at the bottom of scrolling content so it clears the floating nav.
  static const navClearance = 112.0;
}

abstract class AppRadius {
  /// 5px
  static const tag = 5.0;

  /// 14px
  static const thumb = 14.0;

  /// 20px
  static const card = 20.0;

  /// 24px
  static const cardLarge = 24.0;

  /// 32px
  static const sheet = 32.0;

  /// Circular (999px)
  static const pill = 999.0;
}

abstract class AppSizes {
  /// 48px
  static const iconButton = 48.0;

  /// 54px
  static const input = 54.0;

  /// 56px
  static const button = 56.0;

  /// 68px
  static const navBar = 68.0;

  /// 44px
  static const touchMin = 44.0;
}

abstract class AppShadows {
  /// nav shadow is used for the bottom navigation bar and other similar components.
  static const nav = [
    BoxShadow(color: Color(0x2917201C), blurRadius: 32, offset: Offset(0, 12)),
  ];

  /// soft shadow is used for cards and other similar components.
  static const soft = [
    BoxShadow(color: Color(0x0F17201C), blurRadius: 16, offset: Offset(0, 4)),
  ];
}

/// Standard horizontal screen padding.
const kScreenPadding = EdgeInsets.symmetric(horizontal: AppSpacing.screen);

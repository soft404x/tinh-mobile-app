import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';
import '../core/theme/app_spacing.dart';

/// Text-only link button: 15 px bold, primary color (e.g. "I already have an account").
class AppTextButton extends StatelessWidget {
  const AppTextButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expand = true,
    this.minHeight = AppSizes.touchMin,
    this.padding = const EdgeInsets.symmetric(horizontal: AppSpacing.l),
  });

  final String label;
  final VoidCallback? onPressed;

  /// true = fills the width and centers the label, as in the design.
  final bool expand;

  /// Touch area height. Raise it for a bigger tap target, lower it for an inline link.
  final double minHeight;

  /// Touch area padding around the label. Use [EdgeInsets.zero] for the text's own size.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final style = context.text.itemTitle.copyWith(
      color: context.colors.primary,
    );
    final button = TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        minimumSize: Size(0, minHeight),
        padding: padding,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        foregroundColor: context.colors.primary,
        disabledForegroundColor: context.colors.textMuted,
        textStyle: style,
      ),
      child: Text(label, style: style, textAlign: TextAlign.center),
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

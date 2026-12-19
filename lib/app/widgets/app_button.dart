import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

enum AppButtonVariant { primary, secondary, soft }

/// 56 px pill button. primary = green, secondary = white, soft = light green.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.trailingIcon,
    this.leadingIcon,
    this.loading = false,
    this.expand = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final String? trailingIcon;
  final String? leadingIcon;
  final bool loading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final fg = switch (variant) {
      AppButtonVariant.primary => context.colors.onPrimary,
      AppButtonVariant.secondary => context.colors.text,
      AppButtonVariant.soft => context.colors.primary,
    };
    final bg = switch (variant) {
      AppButtonVariant.primary => context.colors.primary,
      AppButtonVariant.secondary => context.colors.surface,
      AppButtonVariant.soft => context.colors.primarySoft,
    };

    final child = loading
        ? SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(strokeWidth: 2.4, color: fg),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leadingIcon != null) ...[
                AppIcon(leadingIcon!, size: 20, color: fg),
                const SizedBox(width: 8),
              ],
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
              if (trailingIcon != null) ...[
                const SizedBox(width: 8),
                AppIcon(trailingIcon!, size: 20, color: fg),
              ],
            ],
          );

    final button = FilledButton(
      onPressed: loading ? null : onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: bg,
        foregroundColor: fg,
        disabledBackgroundColor: loading ? bg : context.colors.border,
        disabledForegroundColor: loading ? fg : context.colors.surface,
      ),
      child: child,
    );
    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

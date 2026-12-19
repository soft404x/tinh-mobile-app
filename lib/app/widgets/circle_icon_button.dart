import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';
import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

/// Round white icon button (back, cart, scan, ...). Optional count badge.
class CircleIconButton extends StatelessWidget {
  const CircleIconButton({
    super.key,
    required this.icon,
    required this.tooltip,
    this.onPressed,
    this.size = AppSizes.iconButton,
    this.iconSize = 22,
    this.background,
    this.iconColor,
    this.badge,
  });

  final String icon;
  final String tooltip; // also the screen-reader label
  final VoidCallback? onPressed;
  final double size;
  final double iconSize;
  final Color? background;
  final Color? iconColor;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Semantics(
        button: true,
        label: badge == null ? tooltip : '$tooltip, $badge',
        excludeSemantics: true,
        child: Material(
          color: background ?? context.colors.surface,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: SizedBox(
              width: size,
              height: size,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AppIcon(
                    icon,
                    size: iconSize,
                    color: iconColor ?? context.colors.text,
                  ),
                  if (badge != null)
                    Positioned(
                      top: size * 0.14,
                      right: size * 0.14,
                      child: Container(
                        constraints: const BoxConstraints(minWidth: 16),
                        height: 16,
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: context.colors.primary,
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                        ),
                        child: Text(
                          badge!,
                          style: TextStyle(
                            color: context.colors.onPrimary,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

/// Profile menu row. Put several in a white card separated by Divider().
class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.icon,
    required this.label,
    this.value,
    this.destructive = false,
    this.onTap,
  });

  final String icon;
  final String label;
  final String? value;
  final bool destructive;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? context.colors.danger : context.colors.text;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: destructive
                    ? context.colors.dangerSoft
                    : context.colors.background,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: AppIcon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: context.text.itemTitle.copyWith(color: color),
              ),
            ),
            if (value != null)
              Text(value!, style: context.text.caption.copyWith(fontSize: 13)),
            if (!destructive) ...[
              const SizedBox(width: 6),
              AppIcon(
                AppIcons.chevron,
                size: 18,
                color: context.colors.iconMuted,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

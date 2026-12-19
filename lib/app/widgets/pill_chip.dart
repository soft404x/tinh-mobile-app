import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Filter chip: green when selected, white otherwise. Optional color swatch dot.
class PillChip extends StatelessWidget {
  const PillChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.swatch,
    this.outlinedSelection = false,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Color? swatch; // for color options (Sage, Black, White)
  final bool outlinedSelection; // soft green + border instead of solid green

  @override
  Widget build(BuildContext context) {
    final solid = selected && !outlinedSelection;
    final bg = solid
        ? context.colors.primary
        : (selected ? context.colors.primarySoft : context.colors.surface);
    final fg = solid
        ? context.colors.onPrimary
        : (selected ? context.colors.primary : context.colors.text);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: bg,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected && outlinedSelection ? context.colors.primary : bg,
            width: 2,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: Container(
            height: 40,
            padding: EdgeInsets.only(left: swatch != null ? 10 : 16, right: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (swatch != null) ...[
                  Container(
                    width: 18,
                    height: 18,
                    decoration: BoxDecoration(
                      color: swatch,
                      shape: BoxShape.circle,
                      border: Border.all(color: context.colors.border),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style:
                      (selected ? context.text.label : context.text.labelMuted)
                          .copyWith(color: fg),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

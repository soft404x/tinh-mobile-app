import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Round category picker used on the category screen rail.
class CategoryCircle extends StatelessWidget {
  const CategoryCircle({
    super.key,
    required this.image,
    required this.label,
    this.selected = false,
    this.onTap,
  });

  final String image;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: SizedBox(
          width: 64,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: context.colors.surface,
                  shape: BoxShape.circle,
                  border: selected
                      ? Border.all(color: context.colors.primary, width: 2)
                      : null,
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  image,
                  width: 46,
                  height: 46,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: selected
                    ? context.text.label.copyWith(fontSize: 13)
                    : context.text.labelMuted.copyWith(
                        fontSize: 13,
                        color: context.colors.text,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

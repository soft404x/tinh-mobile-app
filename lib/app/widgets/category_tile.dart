import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Home grid tile: 3D image + label. Pass [child] instead of [image] for the "More" tile.
class CategoryTile extends StatelessWidget {
  const CategoryTile({
    super.key,
    required this.label,
    this.image,
    this.child,
    this.onTap,
  }) : assert(image != null || child != null);

  final String label;
  final String? image;
  final Widget? child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(22),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 108,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 62,
                height: 62,
                child: child ?? Image.asset(image!, fit: BoxFit.contain),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: context.text.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The 2×2 green squares used on the "More" tile.
class MoreGlyph extends StatelessWidget {
  const MoreGlyph({super.key});

  @override
  Widget build(BuildContext context) {
    Widget sq({bool round = false}) => Container(
      width: 15,
      height: 15,
      decoration: BoxDecoration(
        color: context.colors.primary,
        borderRadius: round ? null : BorderRadius.circular(3.5),
        shape: round ? BoxShape.circle : BoxShape.rectangle,
      ),
    );
    return Center(
      child: SizedBox(
        width: 33,
        height: 33,
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 3,
          crossAxisSpacing: 3,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          children: [sq(), sq(), sq(), sq(round: true)],
        ),
      ),
    );
  }
}

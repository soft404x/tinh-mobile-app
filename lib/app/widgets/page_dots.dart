import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Carousel indicator: short bars, the active one in green.
class PageDots extends StatelessWidget {
  const PageDots({
    super.key,
    required this.count,
    required this.index,
    this.inactiveColor,
  });

  final int count;
  final int index;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return Semantics(
      label: 'Slide ${index + 1} of $count',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          count,
          (i) => AnimatedContainer(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 200),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: 22,
            height: 5,
            decoration: BoxDecoration(
              color: i == index
                  ? context.colors.primary
                  : (inactiveColor ?? context.colors.border),
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ),
      ),
    );
  }
}

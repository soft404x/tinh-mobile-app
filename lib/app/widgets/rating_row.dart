import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

/// ★ 4.7 · 1.2k sold
class RatingRow extends StatelessWidget {
  const RatingRow({super.key, required this.rating, this.meta, this.style});

  final double rating;
  final String? meta;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final text = meta == null
        ? rating.toStringAsFixed(1)
        : '${rating.toStringAsFixed(1)} · $meta';
    return Semantics(
      label:
          'Rated ${rating.toStringAsFixed(1)} out of 5${meta == null ? '' : ', $meta'}',
      excludeSemantics: true,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppIcon(AppIcons.star, size: 13, keepOriginalColors: true),
          const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              style: style ?? context.text.captionBold,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

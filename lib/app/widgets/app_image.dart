import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Shows an asset path or a network URL with the design's light image background.
class AppImage extends StatelessWidget {
  const AppImage(
    this.source, {
    super.key,
    this.width,
    this.height,
    this.radius = 0,
    this.fit = BoxFit.cover,
    this.background,
    this.semanticLabel,
  });

  final String source;
  final double? width;
  final double? height;
  final double radius;
  final BoxFit fit;
  final Color? background;
  final String? semanticLabel;

  bool get _isNetwork => source.startsWith('http');

  @override
  Widget build(BuildContext context) {
    final background = this.background ?? context.colors.imageBackground;
    final placeholder = ColoredBox(
      color: background,
      child: const SizedBox.expand(),
    );
    final image = _isNetwork
        ? CachedNetworkImage(
            imageUrl: source,
            fit: fit,
            placeholder: (_, _) => placeholder,
            errorWidget: (_, _, _) => _broken(context, background),
          )
        : Image.asset(
            source,
            fit: fit,
            errorBuilder: (_, _, _) => _broken(context, background),
          );

    return Semantics(
      image: true,
      label: semanticLabel,
      excludeSemantics: semanticLabel == null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          color: background,
          width: width,
          height: height,
          child: image,
        ),
      ),
    );
  }

  Widget _broken(BuildContext context, Color background) => ColoredBox(
    color: background,
    child: Center(
      child: Icon(
        Icons.image_not_supported_outlined,
        color: context.colors.iconMuted,
      ),
    ),
  );
}

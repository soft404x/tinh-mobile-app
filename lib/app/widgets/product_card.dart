import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';
import 'app_icon.dart';
import 'app_image.dart';
import 'rating_row.dart';
import 'tag_chip.dart';
import '../core/extensions/context_theme_x.dart';

/// Product tile: photo, heart, tag, name, rating, price, round add button.
/// Put it in a 2-column grid with childAspectRatio ≈ 0.70.
class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    this.tag,
    this.tagTone = TagTone.blue,
    this.rating,
    this.meta,
    this.isFavorite = false,
    this.onTap,
    this.onAdd,
    this.onFavorite,
  });

  final String image;
  final String name;
  final String price; // already formatted, e.g. "$49.00"
  final String? tag;
  final TagTone tagTone;
  final double? rating;
  final String? meta;
  final bool isFavorite;
  final VoidCallback? onTap;
  final VoidCallback? onAdd;
  final VoidCallback? onFavorite;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(AppRadius.card),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AspectRatio(
                    aspectRatio: 153 / 124,
                    child: AppImage(
                      image,
                      radius: AppRadius.thumb,
                      semanticLabel: name,
                    ),
                  ),
                  const SizedBox(height: 9),
                  if (tag != null) ...[
                    TagChip(tag!, tone: tagTone),
                    const SizedBox(height: 5),
                  ],
                  Text(
                    name,
                    style: context.text.itemTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (rating != null) ...[
                    const SizedBox(height: 5),
                    RatingRow(rating: rating!, meta: meta),
                  ],
                  const SizedBox(height: 7),
                  Padding(
                    padding: const EdgeInsets.only(right: 40),
                    child: Text(
                      price,
                      style: context.text.price,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            if (onFavorite != null)
              Positioned(
                top: 4,
                right: 4,
                child: IconButton(
                  tooltip: isFavorite ? 'Remove from saved' : 'Save',
                  onPressed: onFavorite,
                  icon: AppIcon(
                    isFavorite ? AppIcons.heartFilled : AppIcons.heart,
                    size: 20,
                    color: context.colors.heart,
                  ),
                ),
              ),
            if (onAdd != null)
              Positioned(
                right: 4,
                bottom: 4,
                child: Semantics(
                  button: true,
                  label: 'Add $name to cart',
                  excludeSemantics: true,
                  child: InkResponse(
                    onTap: onAdd,
                    radius: 24,
                    child: Container(
                      width: 46, // 34 px circle inside a 46 px touch area
                      height: 46,
                      alignment: Alignment.center,
                      child: Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: context.colors.primary,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: AppIcon(
                          AppIcons.plus,
                          size: 18,
                          color: context.colors.onPrimary,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

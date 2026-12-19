import 'package:material_ui/material_ui.dart';

import 'app_image.dart';
import 'quantity_stepper.dart';
import '../core/extensions/context_theme_x.dart';

class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.image,
    required this.name,
    required this.variant,
    required this.price,
    required this.quantity,
    required this.onQuantityChanged,
    this.onTap,
  });

  final String image;
  final String name;
  final String variant;
  final String price; // formatted line total
  final int quantity;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.colors.surface,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              AppImage(
                image,
                width: 80,
                height: 80,
                radius: 16,
                semanticLabel: name,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: context.text.itemTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      variant,
                      style: context.text.caption.copyWith(fontSize: 13),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      price,
                      style: context.text.price.copyWith(
                        fontSize: 15,
                        color: context.colors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              QuantityStepper(value: quantity, onChanged: onQuantityChanged),
            ],
          ),
        ),
      ),
    );
  }
}

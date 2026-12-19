import 'package:material_ui/material_ui.dart';

import '../core/theme/app_colors.dart';
import '../core/extensions/context_theme_x.dart';

/// Dark green promo card with a photo on the right and a "Shop now" pill.
class PromoBanner extends StatelessWidget {
  const PromoBanner({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    this.buttonLabel = 'Shop now',
    this.onPressed,
    this.height = 168,
  });

  final String title;
  final String subtitle;
  final String image;
  final String buttonLabel;
  final VoidCallback? onPressed;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const ColoredBox(color: AppColors.promoDark),
            Positioned(
              right: -40,
              top: 0,
              bottom: 0,
              child: Image.asset(image, fit: BoxFit.cover),
            ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.promoDark,
                    AppColors.promoDark,
                    Color(0x001B4A39),
                  ],
                  stops: [0, 0.4, 0.75],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: 190,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.text.title.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: context.text.caption.copyWith(
                        fontSize: 13,
                        color: AppColors.onPrimaryMuted,
                      ),
                    ),
                    const Spacer(),
                    FilledButton(
                      onPressed: onPressed,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.promoButton,
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        textStyle: context.text.label,
                      ),
                      child: Text(buttonLabel),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

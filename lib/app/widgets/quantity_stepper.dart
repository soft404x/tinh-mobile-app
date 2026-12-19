import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

enum StepperSize { small, large }

/// − qty + control. small = cart rows, large = product buy bar.
class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 1,
    this.max = 99,
    this.size = StepperSize.small,
  });

  final int value;
  final ValueChanged<int> onChanged;
  final int min;
  final int max;
  final StepperSize size;

  @override
  Widget build(BuildContext context) {
    final large = size == StepperSize.large;
    final btn = large ? 44.0 : 34.0;
    Widget circle(
      String icon,
      String label,
      bool enabled,
      VoidCallback onTap, {
      bool filled = false,
    }) {
      return Semantics(
        button: true,
        enabled: enabled,
        label: label,
        excludeSemantics: true,
        child: InkResponse(
          onTap: enabled ? onTap : null,
          radius: btn / 2 + 4,
          child: Container(
            width: btn,
            height: btn,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: filled
                  ? context.colors.primary
                  : (large ? context.colors.background : Colors.transparent),
            ),
            alignment: Alignment.center,
            child: AppIcon(
              icon,
              size: large ? 18 : 16,
              color: filled
                  ? context.colors.surface
                  : (enabled ? context.colors.text : context.colors.iconMuted),
            ),
          ),
        ),
      );
    }

    return Container(
      height: large ? 56 : 40,
      padding: EdgeInsets.symmetric(horizontal: large ? 6 : 3),
      decoration: BoxDecoration(
        color: large ? context.colors.surface : context.colors.background,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          circle(
            AppIcons.minus,
            'Decrease quantity',
            value > min,
            () => onChanged(value - 1),
          ),
          SizedBox(
            width: large ? 28 : 22,
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: context.text.label.copyWith(fontSize: large ? 16 : 15),
            ),
          ),
          circle(
            AppIcons.plus,
            'Increase quantity',
            value < max,
            () => onChanged(value + 1),
            filled: true,
          ),
        ],
      ),
    );
  }
}

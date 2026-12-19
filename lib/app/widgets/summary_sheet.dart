import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';
import '../core/extensions/context_theme_x.dart';

/// label ········ value
class SummaryRow extends StatelessWidget {
  const SummaryRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasize = false,
    this.valueColor,
  });

  final String label;
  final String value;
  final bool emphasize; // the big "Total" row
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final big = context.text.title.copyWith(
      fontSize: 20,
      fontWeight: FontWeight.w800,
    );
    return Row(
      children: [
        Expanded(
          child: Text(label, style: emphasize ? big : context.text.labelMuted),
        ),
        Text(
          value,
          style: emphasize
              ? big
              : (valueColor != null
                    ? context.text.label.copyWith(color: valueColor)
                    : context.text.labelMuted),
        ),
      ],
    );
  }
}

/// White sheet with rounded top corners pinned to the bottom (cart, checkout).
/// Use as `bottomNavigationBar:` so it stays above the keyboard and safe area.
class BottomActionSheet extends StatelessWidget {
  const BottomActionSheet({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.sheet),
        ),
      ),
      child: SafeArea(
        top: false,
        minimum: const EdgeInsets.only(bottom: 26),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screen,
            24,
            AppSpacing.screen,
            0,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}

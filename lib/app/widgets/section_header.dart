import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.actionLabel = 'See all',
    this.onAction,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: context.text.title)),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              textStyle: context.text.labelMuted,
            ),
            child: Text(actionLabel!, style: context.text.labelMuted),
          ),
      ],
    );
  }
}

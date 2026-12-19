import 'package:material_ui/material_ui.dart';

import 'app_icon.dart';
import 'circle_icon_button.dart';
import '../core/extensions/context_theme_x.dart';

/// Pill search box plus a round action button (scan or filter).
class SearchField extends StatelessWidget {
  const SearchField({
    super.key,
    this.hint = 'Search',
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.onTap,
    this.readOnly = false,
    this.actionIcon = AppIcons.scan,
    this.actionTooltip = 'Scan barcode',
    this.onAction,
  });

  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onTap; // use with readOnly to open a search screen
  final bool readOnly;
  final String? actionIcon; // null hides the button
  final String actionTooltip;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: controller,
            onChanged: onChanged,
            onSubmitted: onSubmitted,
            onTap: onTap,
            readOnly: readOnly,
            textInputAction: TextInputAction.search,
            style: context.text.label.copyWith(fontWeight: FontWeight.w500),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: context.text.labelMuted,
              constraints: const BoxConstraints(minHeight: 52, maxHeight: 52),
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
              prefixIcon: Padding(
                padding: EdgeInsets.only(left: 18, right: 10),
                child: AppIcon(
                  AppIcons.search,
                  size: 20,
                  color: context.colors.textMuted,
                ),
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 48),
            ),
          ),
        ),
        if (actionIcon != null) ...[
          const SizedBox(width: 12),
          CircleIconButton(
            icon: actionIcon!,
            tooltip: actionTooltip,
            onPressed: onAction,
            size: 52,
          ),
        ],
      ],
    );
  }
}

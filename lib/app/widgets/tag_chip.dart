import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';
import '../core/extensions/context_theme_x.dart';

enum TagTone { blue, green, red }

/// Small label such as NEW, BESTSELLER, IN STOCK, −10%.
class TagChip extends StatelessWidget {
  const TagChip(this.label, {super.key, this.tone = TagTone.blue});

  final String label;
  final TagTone tone;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (tone) {
      TagTone.blue => (context.colors.tagBlueBg, context.colors.tagBlueText),
      TagTone.green => (context.colors.primarySoft, context.colors.primary),
      TagTone.red => (context.colors.dangerSoft, context.colors.danger),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.tag),
      ),
      child: Text(
        label.toUpperCase(),
        style: context.text.tag.copyWith(color: fg),
      ),
    );
  }
}

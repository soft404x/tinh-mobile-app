import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';
import 'circle_icon_button.dart';
import '../core/extensions/context_theme_x.dart';

/// Round button · centered title · round button. Pass null to leave a side empty.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
  });

  final String title;
  final CircleIconButton? leading;
  final CircleIconButton? trailing;

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(
      width: AppSizes.iconButton,
      height: AppSizes.iconButton,
    );
    return Row(
      children: [
        leading ?? gap,
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: context.text.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing ?? gap,
      ],
    );
  }
}

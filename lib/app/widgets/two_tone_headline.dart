import 'package:material_ui/material_ui.dart';

import '../core/extensions/context_theme_x.dart';

/// Big headline with the second line in brand green ("Everything you need, / delivered today.").
class TwoToneHeadline extends StatelessWidget {
  const TwoToneHeadline(this.first, this.second, {super.key});

  final String first;
  final String second;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: context.text.headline,
        children: [
          TextSpan(text: '$first\n'),
          TextSpan(
            text: second,
            style: TextStyle(color: context.colors.primary),
          ),
        ],
      ),
    );
  }
}

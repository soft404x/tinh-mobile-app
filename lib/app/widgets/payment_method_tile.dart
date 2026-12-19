import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../gen/assets.gen.dart';
import '../core/extensions/context_theme_x.dart';

enum PaymentMethod { khqr, cash, card }

extension PaymentMethodX on PaymentMethod {
  String get logo => switch (this) {
    PaymentMethod.khqr => Assets.icons.payment.khqr,
    PaymentMethod.cash => Assets.icons.payment.cash,
    PaymentMethod.card => Assets.icons.payment.card,
  };
  String get title => switch (this) {
    PaymentMethod.khqr => 'KHQR',
    PaymentMethod.cash => 'Cash on delivery',
    PaymentMethod.card => 'Credit or debit card',
  };
  String get subtitle => switch (this) {
    PaymentMethod.khqr => 'ABA, ACLEDA, Wing or any bank app',
    PaymentMethod.cash => 'Pay the rider in USD or riel',
    PaymentMethod.card => 'Visa, Mastercard, UnionPay',
  };
}

/// One row of the payment radio group (logo, text, radio ring, green border when selected).
class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    super.key,
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final PaymentMethod method;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      inMutuallyExclusiveGroup: true,
      checked: selected,
      button: true,
      label: '${method.title}. ${method.subtitle}',
      excludeSemantics: true,
      child: Material(
        color: context.colors.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: BorderSide(
            color: selected ? context.colors.primary : context.colors.surface,
            width: 2,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(22),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
            child: Row(
              children: [
                SvgPicture.asset(method.logo, width: 42, height: 42),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(method.title, style: context.text.itemTitle),
                      const SizedBox(height: 2),
                      Text(method.subtitle, style: context.text.caption),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 150),
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? context.colors.primary
                          : context.colors.iconMuted,
                      width: selected ? 7 : 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

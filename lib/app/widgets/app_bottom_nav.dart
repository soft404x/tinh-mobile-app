import 'package:material_ui/material_ui.dart';

import '../core/theme/app_spacing.dart';
import 'app_icon.dart';
import '../core/extensions/context_theme_x.dart';

class NavItem {
  const NavItem(this.label, this.icon, [this.activeIcon]);
  final String label;
  final String icon;
  final String? activeIcon;
}

/// Floating pill nav. Use with `Scaffold(extendBody: true, bottomNavigationBar: AppBottomNav(...))`
/// and leave [AppSpacing.navClearance] of bottom padding in scrolling content.
class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.items = defaultItems,
  });

  static const defaultItems = [
    NavItem('Home', AppIcons.home, AppIcons.homeFilled),
    NavItem('tinh AI', AppIcons.chat),
    NavItem('Saved', AppIcons.heart, AppIcons.heartFilled),
    NavItem('Profile', AppIcons.user),
  ];

  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<NavItem> items;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(22, 0, 22, 22),
      child: Container(
        height: AppSizes.navBar,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: context.colors.surface,
          borderRadius: BorderRadius.all(Radius.circular(34)),
          boxShadow: AppShadows.nav,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (var i = 0; i < items.length; i++)
              Semantics(
                button: true,
                selected: i == currentIndex,
                label: items[i].label,
                excludeSemantics: true,
                child: InkWell(
                  onTap: () => onTap(i),
                  borderRadius: BorderRadius.circular(26),
                  child: AnimatedContainer(
                    duration: reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 220),
                    curve: Curves.easeOut,
                    height: 52,
                    padding: EdgeInsets.symmetric(
                      horizontal: i == currentIndex ? 20 : 14,
                    ),
                    decoration: BoxDecoration(
                      color: i == currentIndex
                          ? context.colors.primarySoft
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(26),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AppIcon(
                          i == currentIndex
                              ? (items[i].activeIcon ?? items[i].icon)
                              : items[i].icon,
                          size: i == currentIndex ? 22 : 24,
                          color: i == currentIndex
                              ? context.colors.primary
                              : context.colors.textMuted,
                        ),
                        if (i == currentIndex) ...[
                          const SizedBox(width: 8),
                          Text(
                            items[i].label,
                            style: context.text.label.copyWith(
                              fontSize: 15,
                              color: context.colors.primary,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

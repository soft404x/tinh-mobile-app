import 'package:material_ui/material_ui.dart';

enum SafeAreaType { none, top, bottom, left, right, all }

class const AppScaffold({
  super.key,

  /// The child widget to be displayed inside the scaffold.
  required final Widget child,

  /// The type of safe area to be applied to the scaffold.
  final SafeAreaType safeAreaType = SafeAreaType.all,

  /// The app bar widget to be displayed at the top of the scaffold.
  final PreferredSizeWidget? appBar,

  /// The padding to be applied to the child widget.
  final EdgeInsets? childPadding,

  /// The floating action button widget to be displayed in the scaffold.
  Widget? floatingActionButton,

  /// The location of the floating action button in the scaffold.
  FloatingActionButtonLocation? floatingActionButtonLocation,

  /// The animator for the floating action button in the scaffold.
  FloatingActionButtonAnimator? floatingActionButtonAnimator,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: appBar,
    body: SafeArea(
      top: safeAreaType == SafeAreaType.all || safeAreaType == SafeAreaType.top,
      bottom:
          safeAreaType == SafeAreaType.all ||
          safeAreaType == SafeAreaType.bottom,
      left:
          safeAreaType == SafeAreaType.all || safeAreaType == SafeAreaType.left,
      right:
          safeAreaType == SafeAreaType.all ||
          safeAreaType == SafeAreaType.right,
      child: Padding(padding: childPadding ?? .all(20), child: child),
    ),
  );
}

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tinh_app/app/routes/app_routes.dart';

extension ContextNavX on BuildContext {
  void goBack() => pop();

  void goHome() => go(AppRoutes.home);
  void goWelcome() => go(AppRoutes.welcome);
}

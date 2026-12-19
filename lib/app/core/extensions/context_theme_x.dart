import 'package:material_ui/material_ui.dart';
import 'package:tinh_app/app/core/theme/app_colors.dart';
import 'package:tinh_app/app/core/theme/app_text_styles.dart';

extension ContextThemeX on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;

  ThemeData get theme => Theme.of(this);

  TextTheme get textTheme => theme.textTheme;

  AppText get text => AppText(colors);

  ColorScheme get colorScheme => theme.colorScheme;

  Color get primaryColor => colorScheme.primary;
  Color get onPrimaryColor => colorScheme.onPrimary;
  Color get primaryContainerColor => colorScheme.primaryContainer;
  Color get onPrimaryContainerColor => colorScheme.onPrimaryContainer;
  Color get secondaryColor => colorScheme.secondary;
  Color get onSecondaryColor => colorScheme.onSecondary;
  Color get surfaceColor => colorScheme.surface;
  Color get onSurfaceColor => colorScheme.onSurface;
  Color get onSurfaceVariantColor => colorScheme.onSurfaceVariant;
  Color get surfaceContainerLowestColor => colorScheme.surfaceContainerLowest;
  Color get surfaceContainerLowColor => colorScheme.surfaceContainerLow;
  Color get errorColor => colorScheme.error;
  Color get onErrorColor => colorScheme.onError;
  Color get outlineColor => colorScheme.outline;
  Color get outlineVariantColor => colorScheme.outlineVariant;
}

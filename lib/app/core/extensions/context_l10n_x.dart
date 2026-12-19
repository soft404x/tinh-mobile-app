import 'package:material_ui/material_ui.dart';
import 'package:tinh_app/l10n/app_localizations.dart';

extension ContextL10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
  Locale get locale => Localizations.localeOf(this);
}

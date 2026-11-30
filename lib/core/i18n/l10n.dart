import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../l10n/generated/app_localizations_en.dart';

export '../../l10n/generated/app_localizations.dart';

extension L10nContextX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
}

/// For controllers and snackbars without a BuildContext in hand.
AppLocalizations get l10n {
  final context = Get.context;
  if (context == null) return AppLocalizationsEn();
  return AppLocalizations.of(context);
}

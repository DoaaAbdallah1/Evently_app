import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

extension ContextExtension on BuildContext {
  // Screen Dimensions
  double get width => MediaQuery.sizeOf(this).width;

  double get height => MediaQuery.sizeOf(this).height;

  // Screen Orientation
  bool get isPortrait => MediaQuery.orientationOf(this) == Orientation.portrait;

  bool get isLandscape =>
      MediaQuery.orientationOf(this) == Orientation.landscape;

  // Screen Padding
  EdgeInsets get screenPadding => MediaQuery.paddingOf(this);

  double get topPadding => MediaQuery.paddingOf(this).top;

  double get bottomPadding => MediaQuery.paddingOf(this).bottom;

  // Keyboard
  double get keyboardHeight => MediaQuery.viewInsetsOf(this).bottom;

  bool get isKeyboardVisible => keyboardHeight > 0;
  // Localization
  AppLocalizations get l10n => AppLocalizations.of(this);

  bool get isArabic => l10n.localeName == 'ar';

  bool get isRTL => Directionality.of(this) == TextDirection.rtl;
  // Theme
  ThemeData get theme => Theme.of(this);

  ColorScheme get colorScheme => theme.colorScheme;

  TextTheme get textTheme => theme.textTheme;

  bool get isDarkMode => theme.brightness == Brightness.dark;

  }

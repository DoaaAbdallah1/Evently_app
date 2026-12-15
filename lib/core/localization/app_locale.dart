import 'package:flutter/material.dart';

class AppLocale {
  static final ValueNotifier<Locale> current =
      ValueNotifier(const Locale('en'));

  static void change(Locale locale) {
    current.value = locale;
  }
}
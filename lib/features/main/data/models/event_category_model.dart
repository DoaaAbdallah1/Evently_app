
import 'package:flutter/material.dart';

class EventCategoryModel {
  final String id;
  final String nameAr;
  final String nameEn;
  final IconData icon;
  final String? lightImage;
  final String? darkImage;

  const EventCategoryModel({
    required this.id,
    required this.nameAr,
    required this.nameEn,
    required this.icon,
     this.lightImage,
     this.darkImage,
  });

  String getName(String languageCode) {
    return languageCode == 'ar' ? nameAr : nameEn;
  }

  String? getImage(ThemeMode themeMode, Brightness brightness) {
    final isDark = themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            brightness == Brightness.dark);

    return isDark ? darkImage : lightImage;
  }
}

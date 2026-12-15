
import 'package:flutter/material.dart';

abstract class AppColors {
  // Brand
  static const Color primary = Color(0xFF0E3A99);
  static const Color primaryDark = Color(0xFF457AED);

  // Common
  static const Color white = Color(0xFFFFFFFF);
  static const Color disabled = Color(0xFFB9B9B9);

  // Light Mode
  static const Color lightBackground = Color(0xFFF4F7FF);
  static const Color lightMainText = Color(0xFF1C1C1C);
  static const Color lightSecondaryText = Color(0xFF686868);
  static const Color lightBorder = Color(0xFFF0F0F0);

  // Dark Mode
  static const Color darkBackground = Color(0xFF000F30);
  static const Color darkMainText = Color(0xFFFFFFFF);
  static const Color darkSecondaryText = Color(0xFFD6D6D6);
  static const Color darkInput = Color(0xFF001440);
  static const Color darkBorder = Color(0xFF002D8F);

  // Status
  static const Color success = Color(0xFF2ECC71);
  static const Color warning = Color(0xFFF2994A);
  static const Color error = Color(0xFFFF3232);
}

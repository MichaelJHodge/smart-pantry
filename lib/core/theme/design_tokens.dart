import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  static const primary = Color(0xFF1F7A68);
  static const secondary = Color(0xFF3E9B86);
  static const accent = Color(0xFFE2A458);
  static const background = Color(0xFFF4F6F5);
  static const surface = Colors.white;
  static const textPrimary = Color(0xFF17312C);
  static const textSecondary = Color(0xFF61736E);
  static const border = Color(0xFFDCE3E1);
  static const danger = Color(0xFFCF4B4B);
  static const warning = Color(0xFFD58E39);
  static const success = Color(0xFF3F8E61);
}

class AppSpacing {
  const AppSpacing._();

  static const xs = 8.0;
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 24.0;
}

class AppRadii {
  const AppRadii._();

  static const container = 20.0;
  static const card = 16.0;
  static const chip = 14.0;
  static const input = 16.0;
  static const bottomNav = 24.0;
  static const pill = 999.0;
}

class AppMotion {
  const AppMotion._();

  static const fast = Duration(milliseconds: 180);
  static const medium = Duration(milliseconds: 280);
}

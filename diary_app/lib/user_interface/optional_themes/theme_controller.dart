
import 'package:flutter/material.dart';
import 'themes_manager.dart';

class ThemeController {
  ThemeController._();

  static final ThemeController instance = ThemeController._();

  final ValueNotifier<AvailableThemes> currentTheme =
      ValueNotifier<AvailableThemes>(AvailableThemes.main);

  void setTheme(AvailableThemes theme) {
    currentTheme.value = theme;
  }
}

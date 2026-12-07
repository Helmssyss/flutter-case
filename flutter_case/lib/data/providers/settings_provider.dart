import 'package:flutter/material.dart';
import 'package:flutter_case/data/core/utils/logger_mixin.dart';

class SettingsProvider extends ChangeNotifier with LoggerMixin {
  static const String _themeKey = "theme";
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  Future<void> setThemeMode(ThemeMode theme) async {
    _themeMode = theme;
    notifyListeners();
  }
}

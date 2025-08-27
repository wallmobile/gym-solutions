import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/app_colors.dart';

class ThemeChanger with ChangeNotifier {
  var _themeMode = ThemeMode.light;
  ThemeMode get themeMode => _themeMode;

  final String _themeKey = 'selected_theme';

  ThemeChanger() {
    _loadTheme();
  }

  void setTheme(themeMode) async {
    _themeMode = themeMode;
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        systemNavigationBarColor: AppColors.primaryDarkColor,
        statusBarColor: AppColors.primaryLightSoftColor,
      ),
    );
    await _saveTheme();
    notifyListeners();
  }

  Future<void> _saveTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, _themeMode.index);
    notifyListeners();
  }

  Future<void> _loadTheme() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? savedTheme = prefs.getInt(_themeKey);
    if (savedTheme != null) {
      _themeMode = ThemeMode.values[savedTheme];
      notifyListeners();
    }
    notifyListeners();
  }
}

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppThemeProvider extends ChangeNotifier {
  String? themeMode;
  ThemeMode? appTheme;

  Future<void> changeTheme(String theme) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (themeMode == theme)
      return;
    else {
      themeMode = theme;
      if (theme == 'light') {
        appTheme = ThemeMode.light;
      } else {
        appTheme = ThemeMode.dark;
      }

      await prefs.setString('Theme', theme);
      notifyListeners();
    }
  }

  Future<void> loadTheme() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    themeMode = prefs.getString('Theme') ?? 'light';
    appTheme = themeMode == 'light' ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }
}

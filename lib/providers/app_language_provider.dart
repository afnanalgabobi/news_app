import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguageProvider extends ChangeNotifier {
  Locale? locale;
  String? codeLanguage;

  Future<void> changeLanguage(String code) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    if (locale == Locale(code))
      return;
    else {
      locale = Locale(code);
      codeLanguage = code;

      await prefs.setString('localeCode', code);
      notifyListeners();
    }
    print('==============');
    print(locale);
    await prefs.setString('localeCode', code);
    notifyListeners();
  }

  Future<void> loadLanguage() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    codeLanguage = prefs.getString('localeCode') ?? 'en';
    locale = codeLanguage == 'en' ? Locale('en') : Locale('ar');
    notifyListeners();
  }
}

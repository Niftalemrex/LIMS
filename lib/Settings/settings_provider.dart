import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier {
  bool _isDarkMode = false;
  String _languageCode = 'en';

  // Supported languages with display names
  static const Map<String, String> supportedLanguages = {
    'en': 'English',
    'am': 'አማርኛ',
    'ti': 'ትግርኛ',
    'om': 'Afaan Oromoo',
    'ar': 'العربية',
    'zh': '中文',
  };

  bool get isDarkMode => _isDarkMode;
  String get languageCode => _languageCode;
  Map<String, String> get languages => supportedLanguages;

  Locale get currentLocale {
    // Handle RTL languages (like Arabic)
    if (_languageCode == 'ar') {
      return const Locale('ar', 'SA'); // Arabic - Saudi Arabia
    }
    return Locale(_languageCode);
  }

  ThemeMode get currentThemeMode =>
      _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  void toggleTheme([bool? isDark]) {
    _isDarkMode = isDark ?? !_isDarkMode;
    notifyListeners();
  }

  void setLanguage(String langCode) {
    if (supportedLanguages.containsKey(langCode) && _languageCode != langCode) {
      _languageCode = langCode;
      notifyListeners();
    }
  }

  // Helper to get language name from code
  String getLanguageName(String code) {
    return supportedLanguages[code] ?? 'English';
  }
}
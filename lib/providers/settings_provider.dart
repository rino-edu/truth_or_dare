import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  bool _isDarkTheme = false;
  bool _isVoiceEnabled = true;

  bool get isDarkTheme => _isDarkTheme;
  bool get isVoiceEnabled => _isVoiceEnabled;

  SettingsProvider() {
    _loadSettings(); // Загружаем настройки при создании провайдера
  }

  void _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkTheme = prefs.getBool('isDarkTheme') ?? false;
    _isVoiceEnabled = prefs.getBool('isVoiceEnabled') ?? true;
    notifyListeners();
  }

  void toggleTheme() async {
    _isDarkTheme = !_isDarkTheme;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkTheme', _isDarkTheme);
  }

  void toggleVoice() async {
    _isVoiceEnabled = !_isVoiceEnabled;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isVoiceEnabled', _isVoiceEnabled);
  }
}

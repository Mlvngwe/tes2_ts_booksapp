// lib/chapter15/theme_manager.dart (REVISED AND FIXED)

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'themes.dart'; // Impor tema Anda

enum ThemeType { light, dark }

class ThemeManager with ChangeNotifier {
  static const String _themeKey = 'theme_id';
  ThemeData _currentTheme;
  ThemeType _themeType = ThemeType.light; // Default

  // Konstruktor sekarang menjadi sinkron dan sederhana
  ThemeManager() : _currentTheme = lightTheme;

  ThemeData get currentTheme => _currentTheme;
  ThemeType get themeType => _themeType;

  // Fungsi init terpisah untuk memuat tema, dipanggil dari main()
  Future<void> initTheme() async {
    await _loadTheme();
  }

  Future<void> switchTheme() async {
    _themeType = _themeType == ThemeType.light ? ThemeType.dark : ThemeType.light;
    _setTheme(_themeType);
    await _saveTheme(_themeType);
    notifyListeners();
  }

  // Fungsi privat untuk mengatur tema berdasarkan tipe
  void _setTheme(ThemeType type) {
    _themeType = type;
    _currentTheme = type == ThemeType.light ? lightTheme : darkTheme;
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_themeKey) ?? 0;
    _setTheme(ThemeType.values[themeIndex]);
    // Tidak perlu notifyListeners() di sini karena ini terjadi sebelum UI dibangun
  }

  Future<void> _saveTheme(ThemeType themeType) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_themeKey, themeType.index);
  }
}

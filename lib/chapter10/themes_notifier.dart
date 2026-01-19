import 'package:flutter/material.dart';

//Switching themes using Provider
enum MyThemes { light, dark }

class ThemesNotifier with ChangeNotifier {
  //List all themes. Here we have two themes: light and dark
  static final List<ThemeData> themeData = [
    ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  colorScheme: ColorScheme.fromSwatch().copyWith(
  secondary: Colors.lightBlueAccent, // menggantikan accentColor
  ),
    ),
    ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.orange,
  colorScheme: ColorScheme.fromSwatch(
  brightness: Brightness.dark,
  primarySwatch: Colors.orange,
  ).copyWith(
  secondary: Colors.yellowAccent, // pengganti accentColor
  ),
    )
  ];

  MyThemes _currentTheme = MyThemes.light;
  ThemeData _currentThemeData = themeData[0];

  void switchTheme() => currentTheme == MyThemes.light
      ? currentTheme = MyThemes.dark
      : currentTheme = MyThemes.light;

  set currentTheme(MyThemes theme) {
    _currentTheme = theme;
    _currentThemeData =
        currentTheme == MyThemes.light ? themeData[0] : themeData[1];
    notifyListeners();
    }

  MyThemes get currentTheme => _currentTheme;
  get currentThemeData => _currentThemeData;
}

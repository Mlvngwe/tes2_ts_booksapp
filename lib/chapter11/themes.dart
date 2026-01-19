import 'package:flutter/material.dart';

/// Chapter11: Persisting Data
enum AppThemes { light, dark }

// Themes definitions
ThemeData defaultTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  colorScheme: ColorScheme.fromSwatch().copyWith(
    secondary: Colors.lightBlueAccent,
  ),
  appBarTheme: const AppBarTheme(
    // PERBAIKAN: Ganti 'color' menjadi 'backgroundColor'
    backgroundColor: Colors.blue, 
    iconTheme: IconThemeData(
      color: Colors.white,
    ),
  ),
);

ThemeData pinkTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.pink,
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.pink,
  ).copyWith(
    secondary: Colors.pinkAccent,
  ),
  // Tambahkan AppBarTheme agar konsisten
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.pink,
  ),
);

ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: Colors.orange,
  colorScheme: ColorScheme.fromSwatch(
    brightness: Brightness.dark,
    primarySwatch: Colors.orange,
  ).copyWith(
    secondary: Colors.yellowAccent,
  ),
  // Tambahkan AppBarTheme agar konsisten
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.orange,
  ),
);
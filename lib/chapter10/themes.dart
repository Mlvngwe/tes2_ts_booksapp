import 'package:flutter/material.dart';

// Themes definitions
ThemeData defaultTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: Colors.blue,
  colorScheme: ColorScheme.fromSwatch().copyWith(
    secondary: Colors.lightBlueAccent,
  ),
  appBarTheme: const AppBarTheme(
    // SOLUSI: Ganti 'color' menjadi 'backgroundColor'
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
  // Tambahkan ini juga jika ingin AppBar Pink mengikuti tema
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
  // Tambahkan ini agar AppBar di Dark Mode tidak berwarna default hitam
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.orange,
  ),
);
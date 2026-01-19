// lib/main/themes.dart (REVISED AND FINAL FIX)

import 'package:flutter/material.dart';

// ===================================
// TEMA TERANG (LIGHT THEME)
// ===================================
final ThemeData lightTheme = ThemeData(
  brightness: Brightness.light,
  primaryColor: const Color(0xFFEDE7F6),
  scaffoldBackgroundColor: Colors.white,
  cardColor: const Color(0xFFF5F5F5),

  // AppBar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFFEDE7F6),
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.black87),
    titleTextStyle: TextStyle(
      color: Colors.black87,
      fontSize: 20,
      fontWeight: FontWeight.w500,
    ),
  ),

  // Text Theme
  textTheme: const TextTheme(
    // Untuk teks judul di dalam kartu
    titleMedium: TextStyle(
      color: Colors.black87,
      fontWeight: FontWeight.bold,
      fontSize: 16,
    ),
    // Untuk teks biasa di dalam kartu dan body
    bodyMedium: TextStyle(
      color: Colors.black87,
      fontSize: 14,
    ),
  ),

  // Color Scheme
  colorScheme: ColorScheme.fromSwatch(
    primarySwatch: Colors.deepPurple,
    brightness: Brightness.light,
  ).copyWith(
    secondary: Colors.deepPurpleAccent,
  ),
);

// ===================================
// TEMA GELAP (DARK THEME) - PERBAIKAN UTAMA DI SINI
// ===================================
final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: const Color(0xFF212121),
  scaffoldBackgroundColor: const Color(0xFF303030),
  cardColor: const Color(0xFF424242),

  // AppBar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF212121),
    elevation: 0,
    iconTheme: IconThemeData(color: Colors.white),
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.w500,
    ),
  ),

  // Text Theme
  textTheme: const TextTheme(
    // Untuk teks judul di dalam kartu
    titleMedium: TextStyle(
      color: Colors.white, // <-- WARNA PUTIH UNTUK JUDUL
      fontWeight: FontWeight.bold,
      fontSize: 16,
    ),
    // Untuk teks biasa di dalam kartu dan body
    bodyMedium: TextStyle(
      color: Colors.white70, // <-- WARNA PUTIH KEBUT UNTUK BODY
      fontSize: 14,
    ),
  ),

  // Color Scheme
  // PERBAIKAN: Gunakan ColorScheme.dark() agar tidak menimpa textTheme
  colorScheme: const ColorScheme.dark(
    primary: Colors.deepPurple,
    secondary: Colors.deepPurpleAccent,
    surface: Color(0xFF424242), // Warna kartu/komponen di atas background
  ),

  // Atur warna tombol agar kontras
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      foregroundColor: Colors.white, // Warna teks tombol
      backgroundColor: Colors.deepPurpleAccent, // Warna latar belakang tombol
    ),
  ),
);

import 'package:flutter/material.dart';

final ThemeData darkMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,

  // Color Scheme
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFD0BCFF), // A lighter purple for dark mode
    brightness: Brightness.dark,
    primary: const Color(0xFFD0BCFF),
    secondary: const Color(0xFF38FDE8),
    background: const Color(0xFF141218),
    surface: const Color(0xFF211F26),
  ),

  // AppBar Theme
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent,
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Colors.white,
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Colors.white),
  ),

  // Card Theme
  // cardTheme: CardTheme(
  //   color: const Color(0xFF211F26),
  //   elevation: 2,
  //   shape: RoundedRectangleBorder(
  //     borderRadius: BorderRadius.circular(16),
  //   ),
  //   shadowColor: Colors.black.withOpacity(0.4),
  //   margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  // ),

  // Filled Buttons
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: const Color(0xFFD0BCFF),
      foregroundColor: const Color(0xFF381E72),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      elevation: 4,
      shadowColor: const Color(0xFFD0BCFF).withOpacity(0.2),
    ),
  ),

  // Input Decoration Theme
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white.withOpacity(0.1),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(
        color: Color(0xFFD0BCFF),
        width: 2,
      ),
    ),
  ),

  // Text Theme
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 42,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      height: 1.5,
      color: Colors.white,
    ),
    labelLarge: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: Colors.white,
    ),
  ),

  // NavigationBar Theme
  navigationBarTheme: NavigationBarThemeData(
    indicatorColor: const Color(0xFF4A4458),
    labelTextStyle: MaterialStateProperty.all(
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    ),
  ),
);
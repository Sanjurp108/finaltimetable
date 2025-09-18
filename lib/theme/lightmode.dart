import 'package:flutter/material.dart';

// A modern, clean light theme with a professional color palette.
final ThemeData lightMode = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,

  // --- REFRESHED COLOR SCHEME ---
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF3949AB), // Deep Indigo
    brightness: Brightness.light,
    primary: const Color(0xFF3949AB), // Deep Indigo
    secondary: const Color(0xFFFFA000), // Warm Amber for accents
    background: const Color(0xFFF5F5F7), // Very light grey for background
    surface: Colors.white, // Pure white for cards and surfaces
    onPrimary: Colors.white, // Text on primary color
    onSecondary: Colors.black, // Text on secondary color
    onBackground: const Color(0xFF1C1C1E), // Dark text on background
    onSurface: const Color(0xFF1C1C1E), // Dark text on surfaces
  ),

  // --- APPBAR THEME ---
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.transparent, // Blends with the background
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Color(0xFF1C1C1E), // Dark text color
      fontSize: 20,
      fontWeight: FontWeight.w600,
    ),
    iconTheme: IconThemeData(color: Color(0xFF3949AB)), // Indigo icons
  ),

  // --- FIXED CARD THEME ---
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 4,
    shadowColor: const Color(0x14000000), // Softer shadow (equivalent to Colors.black.withOpacity(0.08))
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16),
    ),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  ),

  // --- FILLED BUTTON THEME ---
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: const Color(0xFF3949AB), // Indigo background
      foregroundColor: Colors.white, // White text
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Slightly less rounded
      ),
      elevation: 2,
    ),
  ),

  // --- INPUT DECORATION THEME ---
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white, // White fill for a cleaner look
    hintStyle: TextStyle(color: Colors.grey.shade500),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: Colors.grey.shade300, // Light grey border
      ),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(
        color: Colors.grey.shade300,
      ),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(
        color: Color(0xFF3949AB), // Indigo border on focus
        width: 2,
      ),
    ),
  ),

  // --- TEXT THEME ---
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 42,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1C1C1E),
    ),
    headlineMedium: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: Color(0xFF1C1C1E),
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      height: 1.5,
      color: Color(0xFF333333),
    ),
    labelLarge: TextStyle(
      fontSize: 15,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),

  // --- NAVIGATION BAR THEME ---
  navigationBarTheme: NavigationBarThemeData(
    indicatorColor: const Color(0xFFC5CAE9), // Light indigo for indicator
    backgroundColor: Colors.white,
    labelTextStyle: WidgetStateProperty.all(
      const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
    ),
  ),
);
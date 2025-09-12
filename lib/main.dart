import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:timeltableai/auth/auth_gate.dart';
import 'package:timeltableai/firebase_options.dart';
import 'package:timeltableai/theme/lightmode.dart';
import 'package:timeltableai/theme/darkmode.dart'; // make sure you have darkMode ThemeData

// Global notifier for theme
ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, __) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const AuthGate(),
          theme: lightMode,      // Light theme
          darkTheme: darkMode,   // Dark theme
          themeMode: currentMode, // Dynamic switching
        );
      },
    );
  }
}

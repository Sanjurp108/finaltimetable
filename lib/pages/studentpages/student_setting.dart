import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeltableai/auth/login_or_register.dart';
import 'package:timeltableai/main.dart'; // for themeNotifier

class StudentSettingsPage extends StatefulWidget {
  const StudentSettingsPage({super.key});

  @override
  State<StudentSettingsPage> createState() => _AdminSettingsPageState();
}

class _AdminSettingsPageState extends State<StudentSettingsPage> {
  bool _isDarkMode = themeNotifier.value == ThemeMode.dark;

  void _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginOrRegister()),
      (route) => false,
    );
  }

  void _toggleDarkMode(bool value) {
    setState(() => _isDarkMode = value);
    themeNotifier.value = _isDarkMode ? ThemeMode.dark : ThemeMode.light;
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 20),
        const Text("Settings", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 30),

        SwitchListTile(
          title: const Text("Dark Mode"),
          value: _isDarkMode,
          onChanged: _toggleDarkMode,
          secondary: const Icon(Icons.dark_mode),
        ),

        const Divider(height: 40, thickness: 1),

        ListTile(
          leading: const Icon(Icons.logout, color: Colors.red),
          title: const Text("Logout", style: TextStyle(color: Colors.red)),
          onTap: () => _logout(context),
        ),
      ],
    );
  }
}

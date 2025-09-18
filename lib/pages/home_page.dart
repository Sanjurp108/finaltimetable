import 'package:flutter/material.dart';
import 'package:timeltableai/auth/auth_service.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Logout method remains the same
  void logout() {
    final auth = AuthServices();
    auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The AppBar now uses the style from your appBarTheme
      appBar: AppBar(
        // The title's color and font will be set by the theme
        title: const Text("Home"),
        // The actions icon color will also be set by the theme
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            tooltip: "Log Out",
          ),
        ],
      ),
      body: const Center(
        child: Text(
          "Welcome to the Home Page!",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
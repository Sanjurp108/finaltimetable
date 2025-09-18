import 'package:flutter/material.dart';
import 'package:timeltableai/pages/login_page.dart';
import 'package:timeltableai/pages/register_page.dart';

class LoginOrRegister extends StatefulWidget {
  const LoginOrRegister({super.key});

  @override
  State<LoginOrRegister> createState() => _LoginOrRegisterState();
}

class _LoginOrRegisterState extends State<LoginOrRegister> {
  // Initially show the login page
  bool _showLoginPage = true;

  // Toggle to switch between login and register pages
  void togglePages() {
    setState(() {
      _showLoginPage = !_showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    // AnimatedSwitcher provides a smooth fade transition between the two pages
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      transitionBuilder: (Widget child, Animation<double> animation) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      // Use the key to tell the switcher that the widget has changed
      child: _showLoginPage
          ? LoginPage(
              key: const ValueKey('LoginPage'),
              onTap: togglePages,
            )
          : RegisterPage(
              key: const ValueKey('RegisterPage'),
              onTap: togglePages,
            ),
    );
  }
}
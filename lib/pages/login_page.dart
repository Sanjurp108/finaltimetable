import 'package:flutter/material.dart';
import 'package:timeltableai/auth/auth_service.dart';
import 'package:timeltableai/coomponents/my_buttons.dart';
import 'package:timeltableai/coomponents/textfields.dart';


class LoginPage extends StatefulWidget {
  final void Function()? onTap;
  const LoginPage({super.key, required this.onTap});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  // Modern login method
  void login(BuildContext context) async {
    // Basic validation
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      _showError("Please fill in all fields.");
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Call the auth service to sign in
      await AuthServices().signINWithEmailPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      // After this, AuthGate will automatically handle navigation.
      // We don't need to do anything else here!

    } catch (e) {
      // Use the exception message from the service
      _showError(e.toString().replaceFirst("Exception: ", ""));
    } finally {
      // Ensure loading state is turned off even if widget is disposed
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // Use a SnackBar for less intrusive error messages
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logo
                Icon(Icons.calendar_today_rounded,
                    size: 80, color: colorScheme.primary),
                const SizedBox(height: 20),

                // Welcome message
                Text(
                  "Welcome Back!",
                  style: textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                Text(
                  "Sign in to continue",
                  style: textTheme.bodyLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

                // Email & Password using our modern custom widget
                MyTextFormField(
                  hintText: 'Email',
                  isPassword: false,
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 16),
                MyTextFormField(
                  hintText: 'Password',
                  isPassword: true,
                  controller: _passwordController,
                ),
                const SizedBox(height: 30),

                // Login button with loading indicator
                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : MyFilledButton(
                        text: "Login",
                        onTap: () => login(context),
                      ),
                const SizedBox(height: 30),

                // Register now toggle
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Not a member?", style: textTheme.bodyLarge),
                    TextButton(
                      onPressed: widget.onTap,
                      child: const Text("Register now"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
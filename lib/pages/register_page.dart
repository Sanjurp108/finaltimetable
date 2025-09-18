import 'package:flutter/material.dart';
import 'package:timeltableai/auth/auth_service.dart';
import 'package:timeltableai/coomponents/my_buttons.dart';
import 'package:timeltableai/coomponents/textfields.dart';


class RegisterPage extends StatefulWidget {
  final void Function()? onTap;

  const RegisterPage({super.key, required this.onTap});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPassController = TextEditingController();
  bool _isLoading = false;

  final List<String> _roles = ['Student', 'Faculty', 'Admin'];
  String? _selectedRole = 'Student';

  // Modern register method
  Future<void> register(BuildContext context) async {
    if (_passwordController.text != _confirmPassController.text) {
      _showError("Passwords do not match.");
      return;
    }
    if (_selectedRole == null) {
      _showError("Please select a role.");
      return;
    }

    setState(() => _isLoading = true);

    try {
      // Call the auth service to sign up
      await AuthServices().signUpWithEmailPassword(
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _selectedRole!,
      );
      // AuthGate will handle the rest!
    } catch (e) {
      _showError(e.toString().replaceFirst("Exception: ", ""));
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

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
                Icon(Icons.person_add_alt_1_rounded,
                    size: 80, color: colorScheme.primary),
                const SizedBox(height: 20),

                Text(
                  "Create Your Account",
                  style: textTheme.headlineMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 40),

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
                const SizedBox(height: 16),
                MyTextFormField(
                  hintText: 'Confirm Password',
                  isPassword: true,
                  controller: _confirmPassController,
                ),
                const SizedBox(height: 16),

                // Modern Dropdown, styled by the theme
                DropdownButtonFormField<String>(
                  value: _selectedRole,
                  // The decoration is inherited from your theme's inputDecorationTheme
                  decoration: const InputDecoration(
                    labelText: 'Select Role',
                  ),
                  items: _roles.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      _selectedRole = newValue;
                    });
                  },
                ),
                const SizedBox(height: 30),

                _isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : MyFilledButton(
                        text: "Register",
                        onTap: () => register(context),
                      ),
                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Already a member?", style: textTheme.bodyLarge),
                    TextButton(
                      onPressed: widget.onTap,
                      child: const Text("Login now"),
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
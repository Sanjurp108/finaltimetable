import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeltableai/auth/auth_service.dart';
import 'package:timeltableai/coomponents/my_buttons.dart';
import 'package:timeltableai/coomponents/textfields.dart';
import 'package:timeltableai/dashboards/admin_dashboard.dart';
import 'package:timeltableai/dashboards/faculty_dashboard.dart';
import 'package:timeltableai/dashboards/student_dashboard.dart';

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

  void login(BuildContext context) async {
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      _showError("Please enter both email and password");
      return;
    }

    setState(() => _isLoading = true);

    try {
      final authService = AuthServices();
      final userCredential = await authService.signINWithEmailPassword(email, password);
      final uid = userCredential.user!.uid;

      // Fetch role from SharedPreferences first
      final prefs = await SharedPreferences.getInstance();
      String? role = prefs.getString('role');

      if (role == null) {
        // Role not cached, fetch from Firestore
        final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();

        if (!doc.exists || doc['role'] == null) {
          _showError("No role found for this user. Contact admin.");
          return;
        }

        role = doc['role'] as String;
        // Cache role locally
        await prefs.setString('role', role);
      }

      // Navigate based on role
      Widget destination;
      if (role == 'Student') {
        destination = const StudentDashboard();
      } else if (role == 'Faculty') {
        destination = const FacultyDashboard();
      } else if (role == 'Admin') {
        destination = const AdminDashboard();
      } else {
        _showError("Invalid role. Contact admin.");
        return;
      }

      // Small delay for smoother transition
      await Future.delayed(const Duration(milliseconds: 200));

      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => destination));
    } catch (e) {
      _showError(e.toString());
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Login Failed"),
        content: Text(message),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo
              Icon(Icons.spa, size: 100, color: Theme.of(context).colorScheme.primary),
              const SizedBox(height: 20),

              // Welcome message
              Text(
                "Welcome to TimeTableAi",
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),

              // Email
              MyTextfield(hintText: 'Email', secure: false, controller: _emailController),
              const SizedBox(height: 10),

              // Password
              MyTextfield(hintText: 'Password', secure: true, controller: _passwordController),
              const SizedBox(height: 25),

              // Login button or loading spinner
              _isLoading
                  ? const CircularProgressIndicator()
                  : MyButton(text: "Login", onTap: () => login(context)),
              const SizedBox(height: 25),

              // Register now
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Not a member?",
                    style: TextStyle(color: Theme.of(context).colorScheme.primary),
                  ),
                  GestureDetector(
                    onTap: widget.onTap,
                    child: Text(
                      " Register now",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

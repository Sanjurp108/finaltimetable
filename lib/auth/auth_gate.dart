import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:timeltableai/auth/auth_service.dart';
import 'package:timeltableai/auth/login_or_register.dart';
import 'package:timeltableai/dashboards/admin_dashboard.dart';
import 'package:timeltableai/dashboards/faculty_dashboard.dart';
import 'package:timeltableai/dashboards/student_dashboard.dart';


class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  Future<String?> _getUserRole(String uid) async {
    try {
      DocumentSnapshot doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (doc.exists && doc.data() != null) {
        // Use a safe cast
        final data = doc.data() as Map<String, dynamic>;
        return data['role'] as String?;
      }
    } catch (e) {
      debugPrint("Error fetching user role: $e");
    }
    return null; // Return null if role not found or on error
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // User is logged out or auth state is loading
          if (!snapshot.hasData) {
            return const LoginOrRegister();
          }

          // User is logged in, now fetch their role
          final user = snapshot.data!;
          return FutureBuilder<String?>(
            future: _getUserRole(user.uid),
            builder: (context, roleSnapshot) {
              // While fetching role, show a clean loading indicator
              if (roleSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              // Handle error or no role found
              if (roleSnapshot.hasError || !roleSnapshot.hasData || roleSnapshot.data == null) {
                return _AuthMessageScreen(
                  message:
                      "Could not verify your role. Please contact an administrator.",
                  onButtonPressed: () => AuthServices().signOut(),
                );
              }

              // Navigate to the correct dashboard based on role
              final role = roleSnapshot.data;
              switch (role) {
                case 'Student':
                  return const StudentDashboard();
                case 'Faculty':
                  return const FacultyDashboard();
                case 'Admin':
                  return const AdminDashboard();
                default:
                  // Handle any other unexpected roles
                  return _AuthMessageScreen(
                    message: "Your user role ('$role') is not recognized.",
                    onButtonPressed: () => AuthServices().signOut(),
                  );
              }
            },
          );
        },
      ),
    );
  }
}

/// A reusable widget for showing error/info messages on the auth gate.
/// Provides a clear action for the user instead of leaving them on a dead screen.
class _AuthMessageScreen extends StatelessWidget {
  final String message;
  final VoidCallback onButtonPressed;

  const _AuthMessageScreen({
    required this.message,
    required this.onButtonPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline_rounded,
                size: 60,
                color: Theme.of(context).colorScheme.error,
              ),
              const SizedBox(height: 20),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 30),
              FilledButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text("Log Out"),
                onPressed: onButtonPressed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
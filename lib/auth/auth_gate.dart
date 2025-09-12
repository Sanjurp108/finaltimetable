import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:timeltableai/dashboards/admin_dashboard.dart';
import 'package:timeltableai/dashboards/faculty_dashboard.dart';
import 'package:timeltableai/dashboards/student_dashboard.dart';
import 'package:timeltableai/auth/login_or_register.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  Future<String?> _getUserRole(String uid) async {
    try {
      DocumentSnapshot doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (doc.exists) {
        return doc['role'] as String?;
      }
    } catch (e) {
      debugPrint("Error fetching role: $e");
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          // 1. Checking auth state
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 2. User not logged in
          if (!snapshot.hasData) {
            return const LoginOrRegister();
          }

          // 3. User is logged in -> fetch role from Firestore
          final user = snapshot.data!;
          return FutureBuilder<String?>(
            future: _getUserRole(user.uid),
            builder: (context, roleSnapshot) {
              if (roleSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (!roleSnapshot.hasData) {
                return const Center(
                  child: Text("No role found. Contact admin."),
                );
              }

              final role = roleSnapshot.data;

              if (role == 'Student') {
                return const StudentDashboard();
              } else if (role == 'Faculty') {
                return const FacultyDashboard();
              } else if (role == 'Admin') {
                return const AdminDashboard();
              } else {
                return const Center(
                  child: Text("Invalid role. Contact admin."),
                );
              }
            },
          );
        },
      ),
    );
  }
}

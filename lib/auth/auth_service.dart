import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class AuthServices {
  // Instance of auth and firestore
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Sign in
  Future<UserCredential> signINWithEmailPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      debugPrint(e.toString()); // For developer logs
      throw Exception(e.message ?? "An unknown error occurred during login.");
    }
  }

  // Sign up (Moved from RegisterPage)
  Future<UserCredential> signUpWithEmailPassword(
    String email,
    String password,
    String role, // Role is now required
  ) async {
    try {
      // 1. Create user in Firebase Auth
      UserCredential userCredential =
          await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      // 2. Save user info (role + email) in a separate Firestore document
      await _firestore.collection("users").doc(userCredential.user!.uid).set({
        "uid": userCredential.user!.uid,
        "email": email,
        "role": role,
        "createdAt": Timestamp.now(),
      });

      return userCredential;
    } on FirebaseAuthException catch (e) {
      debugPrint(e.toString()); // For developer logs
      throw Exception(
          e.message ?? "An unknown error occurred during registration.");
    }
  }

  // Sign out
  Future<void> signOut() async {
    return await _auth.signOut();
  }
}
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeltableai/coomponents/textfields.dart';


class EditStudentProfilePage extends StatefulWidget {
  const EditStudentProfilePage({super.key});

  @override
  State<EditStudentProfilePage> createState() => _EditStudentProfilePageState();
}

class _EditStudentProfilePageState extends State<EditStudentProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _collegeController = TextEditingController();
  final _divisionController = TextEditingController();
  final _rollNumberController = TextEditingController();
  final _streamController = TextEditingController();
  final _classController = TextEditingController();
  bool _isLoading = false;

  // This function is unchanged
  @override
  void initState() {
    super.initState();
    _loadProfile();
  }
  
  // This function is unchanged
  Future<void> _loadProfile() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (doc.exists && mounted) {
        final data = doc.data()!;
        _nameController.text = data['name'] ?? '';
        _collegeController.text = data['college'] ?? '';
        _divisionController.text = data['division'] ?? '';
        _rollNumberController.text = data['rollNumber'] ?? '';
        _streamController.text = data['stream'] ?? '';
        _classController.text = data['class'] ?? '';
      }
    } catch (e) {
      debugPrint("Error loading profile: $e");
    }
  }

  // This function is unchanged
  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return;
    setState(() => _isLoading = true);
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name': _nameController.text.trim(),
        'college': _collegeController.text.trim(),
        'division': _divisionController.text.trim(),
        'rollNumber': _rollNumberController.text.trim(),
        'stream': _streamController.text.trim(),
        'class': _classController.text.trim(),
      }, SetOptions(merge: true));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Profile updated successfully ✅")));
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed to update profile: $e")));
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Custom Back Button and Header ---
                IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                const SizedBox(height: 16),
                Text(
                  "Edit Student Profile",
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),

                // --- Form Fields ---
                Expanded(
                  child: ListView(
                    children: [
                      MyTextFormField(controller: _nameController, hintText: "Full Name", isPassword: false),
                      const SizedBox(height: 20),
                      MyTextFormField(controller: _collegeController, hintText: "College Name", isPassword: false),
                      const SizedBox(height: 20),
                      MyTextFormField(controller: _streamController, hintText: "Stream (e.g., Computer Science)", isPassword: false),
                      const SizedBox(height: 20),
                      MyTextFormField(controller: _classController, hintText: "Class (e.g., SE)", isPassword: false),
                      const SizedBox(height: 20),
                      MyTextFormField(controller: _divisionController, hintText: "Division (e.g., A)", isPassword: false),
                      const SizedBox(height: 20),
                      MyTextFormField(controller: _rollNumberController, hintText: "Roll Number", isPassword: false, keyboardType: TextInputType.number),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                
                // --- Bottom-Anchored Save Button ---
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _isLoading ? null : _saveProfile,
                    child: _isLoading
                        ? Container(
                            width: 24,
                            height: 24,
                            padding: const EdgeInsets.all(2.0),
                            child: CircularProgressIndicator(
                              color: Theme.of(context).colorScheme.onPrimary,
                              strokeWidth: 3,
                            ),
                          )
                        : const Text("Save Changes"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
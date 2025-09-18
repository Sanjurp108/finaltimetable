import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeltableai/coomponents/textfields.dart';


class EditFacultyProfilePage extends StatefulWidget {
  const EditFacultyProfilePage({super.key});

  @override
  State<EditFacultyProfilePage> createState() => _EditFacultyProfilePageState();
}

class _EditFacultyProfilePageState extends State<EditFacultyProfilePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _collegeController = TextEditingController();
  final _streamController = TextEditingController();
  final _subjectsController = TextEditingController();
  final _qualificationsController = TextEditingController();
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
        _streamController.text = data['stream'] ?? '';
        _subjectsController.text = (data['subjects'] as List<dynamic>?)?.join(", ") ?? '';
        _qualificationsController.text = data['qualifications'] ?? '';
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
      final subjectsList = _subjectsController.text.split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList();
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name': _nameController.text.trim(),
        'college': _collegeController.text.trim(),
        'stream': _streamController.text.trim(),
        'subjects': subjectsList,
        'qualifications': _qualificationsController.text.trim(),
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
                  "Edit Faculty Profile",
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
                      MyTextFormField(controller: _subjectsController, hintText: "Subjects (comma separated)", isPassword: false),
                      const SizedBox(height: 20),
                      MyTextFormField(controller: _qualificationsController, hintText: "Qualifications (e.g., PhD, M.Tech)", isPassword: false),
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
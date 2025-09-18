import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeltableai/auth/auth_service.dart';
import 'package:timeltableai/main.dart';
import 'package:timeltableai/pages/adminpages/edit_admin_profile.dart';

class AdminProfilePage extends StatefulWidget {
  const AdminProfilePage({super.key});

  @override
  State<AdminProfilePage> createState() => _AdminProfilePageState();
}

class _AdminProfilePageState extends State<AdminProfilePage> {
  // Use a Stream to listen for real-time profile updates
  Stream<DocumentSnapshot<Map<String, dynamic>>>? _profileStream;

  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      _profileStream = FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .snapshots();
    }
  }

  // THIS FUNCTION IS UNCHANGED
  void _showSettingsSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return ValueListenableBuilder<ThemeMode>(
          valueListenable: themeNotifier,
          builder: (_, currentMode, __) {
            return Wrap(
              children: <Widget>[
                ListTile(
                  title: Text('Settings', style: Theme.of(context).textTheme.titleLarge),
                ),
                SwitchListTile(
                  title: const Text("Dark Mode"),
                  value: currentMode == ThemeMode.dark,
                  onChanged: (value) {
                    themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
                  },
                  secondary: const Icon(Icons.dark_mode_outlined),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.logout, color: Theme.of(context).colorScheme.primary),
                  title: Text("Logout", style: TextStyle(color: Theme.of(context).colorScheme.primary)),
                  onTap: () {
                    Navigator.pop(ctx); // Close bottom sheet
                    AuthServices().signOut(); // Use auth service to sign out
                  },
                ),
              ],
            );
          },
        );
      },
    );
  }

  // THE BUILD METHOD IS REDESIGNED FOR THE NEW UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: _profileStream,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data?.data() == null) {
            return const Center(child: Text("No profile found."));
          }

          final profile = snapshot.data!.data()!;
          final name = profile['name'] ?? "No Name";
          final college = profile['college'] ?? "No College Set";
          final email = profile['email'] ?? "No Email";
          final photoUrl = profile['photoUrl'];

          return Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              // The new, integrated "Profile Card"
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // --- Top Section: Avatar and Settings Button ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(width: 48), // Spacer for centering avatar
                          CircleAvatar(
                            radius: 50,
                            backgroundImage: photoUrl != null ? NetworkImage(photoUrl) : null,
                            child: photoUrl == null
                                ? const Icon(Icons.person, size: 50)
                                : null,
                          ),
                          IconButton(
                            icon: const Icon(Icons.settings_outlined),
                            onPressed: () => _showSettingsSheet(context),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // --- User Info Section ---
                      Text(
                        name,
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        email,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 24),

                      const Divider(),

                      // --- Details Section ---
                      ListTile(
                        leading: const Icon(Icons.school_outlined),
                        title: const Text("College"),
                        subtitle: Text(college),
                      ),
                      const SizedBox(height: 16),

                      // --- Action Button Section ---
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EditAdminProfilePage(),
                              ),
                            );
                          },
                          icon: const Icon(Icons.edit_outlined),
                          label: const Text("Edit Profile"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
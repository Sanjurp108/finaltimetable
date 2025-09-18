import 'dart:io';
import 'package:flutter/material.dart';
import 'package:timeltableai/services/api_services.dart';
import 'package:timeltableai/utils/file_picker.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  bool _isLoading = false;
  bool _isCardPressed = false;

  Future<void> _generateTimetable() async {
    // --- CHANGE: Use try-finally to guarantee loading state is reset ---
    try {
      File? file = await FileHelper.pickFile(context);
      if (file == null) return; // User canceled the picker

      setState(() => _isLoading = true);

      final response = await ApiService.uploadAndPublishTimetable(file);

      // Check for mounted context before showing UI elements
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(response.message),
          backgroundColor: response.success
              ? Colors.green.shade600
              : Theme.of(context).colorScheme.error,
        ),
      );
    } catch (e) {
      // Catch any other unexpected errors
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("An unexpected error occurred: $e"),
          backgroundColor: Theme.of(context).colorScheme.error,
        ),
      );
    } finally {
      // This block will always run, ensuring the loading indicator is turned off
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  // --- No changes needed in the build method ---
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.background,
      body: Center(
        child: GestureDetector(
          onTap: _isLoading ? null : _generateTimetable, // Also add onTap here
          onTapDown: (_) => setState(() => _isCardPressed = true),
          onTapUp: (_) {
            setState(() => _isCardPressed = false);
            // Since the button has its own onTap, the gesture detector's onTap can be removed
            // but for the whole card to be tappable, this is one way.
            // Or just wrap the Card in an InkWell for a ripple effect.
          },
          onTapCancel: () => setState(() => _isCardPressed = false),
          child: AnimatedScale(
            scale: _isCardPressed ? 0.96 : 1.0,
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Container(
                width: 320,
                height: 400,
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Utility",
                          style: textTheme.titleMedium?.copyWith(
                            color: Colors.grey.shade600,
                          ),
                        ),
                        Icon(
                          Icons.grid_on_rounded,
                          color: colorScheme.primary.withOpacity(0.5),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Text(
                      "Generate & Publish",
                      style: textTheme.headlineLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Upload a file to generate and publish the new timetable for all users.",
                      style: textTheme.bodyMedium,
                    ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _isLoading ? null : _generateTimetable,
                        child: _isLoading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: Colors.white,
                                ),
                              )
                            : const Text("Upload & Publish"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
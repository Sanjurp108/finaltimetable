import 'package:flutter/material.dart';

// Renamed to reflect that it's now a TextFormField, which is best practice.
class MyTextFormField extends StatefulWidget {
  final String hintText;
  final bool isPassword; // Renamed from 'secure' for better clarity
  final TextEditingController controller;
  final TextInputType? keyboardType; // Added for more flexibility

  const MyTextFormField({
    super.key,
    required this.hintText,
    required this.isPassword,
    required this.controller,
    this.keyboardType,
  });

  @override
  State<MyTextFormField> createState() => _MyTextFormFieldState();
}

class _MyTextFormFieldState extends State<MyTextFormField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextFormField(
        controller: widget.controller,
        obscureText: _isObscured,
        keyboardType: widget.keyboardType,
        // The InputDecoration will now automatically use the beautiful
        // style defined in your theme's `inputDecorationTheme`.
        decoration: InputDecoration(
          hintText: widget.hintText,
          // No need to define borders, fill colors, or hint styles here anymore!
          // The theme handles it all.

          // The show/hide password toggle logic remains, as it's a functional requirement.
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _isObscured ? Icons.visibility_off : Icons.visibility,
                    // Use a color from the theme for the icon for consistency.
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
                  onPressed: () {
                    setState(() {
                      _isObscured = !_isObscured;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
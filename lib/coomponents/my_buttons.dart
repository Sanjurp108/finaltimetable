import 'package:flutter/material.dart';

// Renamed for clarity, as it's now a specific type of Material button.
class MyFilledButton extends StatelessWidget {
  final void Function()? onTap;
  final String text;

  const MyFilledButton({
    super.key,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // Using FilledButton, the standard Material 3 button.
    // It automatically uses the style from your FilledButtonThemeData.
    return Padding(
      // We apply horizontal padding here to contain the button's layout,
      // matching the original design's spacing.
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: SizedBox(
        // Ensure the button stretches to full width within the padding.
        width: double.infinity,
        child: FilledButton(
          onPressed: onTap,
          // The button's style (padding, shape, colors) is now
          // sourced directly from your app's theme, ensuring consistency.
          child: Text(text),
        ),
      ),
    );
  }
}
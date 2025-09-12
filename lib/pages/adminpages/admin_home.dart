import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:timeltableai/utils/file_picker.dart';
import 'dart:io';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  bool _isLoading = false;

  Future<void> _callAI() async {
    try {
      // Pick file using helper
      File? file = await FileHelper.pickFile();
      if (file == null) return;

      setState(() => _isLoading = true);

      var request = http.MultipartRequest(
        'POST',
        Uri.parse("https://timetableai-backend.onrender.com/upload/"),
      );

      request.files.add(
        await http.MultipartFile.fromPath("file", file.path),
      );

      // Send request
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ AI processed file successfully!")),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Failed: ${response.statusCode}")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ Error: $e")),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: _isLoading
          ? const CircularProgressIndicator()
          : ElevatedButton.icon(
              icon: const Icon(Icons.smart_toy),
              label: const Text("Call AI"),
              onPressed: _callAI,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
    );
  }
}

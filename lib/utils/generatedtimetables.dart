// lib/pages/generated_timetable_page.dart

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:timeltableai/services/api_config.dart'; // <-- 1. IMPORT the new config file

class GeneratedTimetablePage extends StatefulWidget {
  const GeneratedTimetablePage({super.key});

  @override
  State<GeneratedTimetablePage> createState() => _GeneratedTimetablePageState();
}

class _GeneratedTimetablePageState extends State<GeneratedTimetablePage> {
  List<String> files = [];
  bool _loading = true;

  // --- 2. REMOVE the old, incorrect baseUrl ---
  // static const String baseUrl = "http://127.0.0.1:8000";

  @override
  void initState() {
    super.initState();
    fetchTimetableFiles();
  }

  Future<void> fetchTimetableFiles() async {
    try {
      // --- 3. USE the centralized baseUrl ---
      final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/list-files"));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (mounted) {
          setState(() {
            files = List<String>.from(data["files"]);
            _loading = false;
          });
        }
      } else {
        throw Exception("Failed to load files (status: ${response.statusCode})");
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  Future<void> downloadAndOpenFile(String fileName) async {
    try {
      // --- 4. USE the centralized baseUrl ---
      final response = await http.get(Uri.parse("${ApiConfig.baseUrl}/download/$fileName"));
      if (response.statusCode == 200) {
        final dir = await getApplicationDocumentsDirectory();
        final file = File("${dir.path}/$fileName");
        await file.writeAsBytes(response.bodyBytes);

        // Open the downloaded file
        final result = await OpenFile.open(file.path);
        if (result.type != ResultType.done) {
           // Optional: Show a message if the file couldn't be opened
           ScaffoldMessenger.of(context).showSnackBar(
             SnackBar(content: Text('Could not open file: ${result.message}')),
           );
        }
      } else {
        throw Exception("Failed to download file (status: ${response.statusCode})");
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error downloading file: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // No changes needed in the build method
    return Scaffold(
      appBar: AppBar(title: const Text("Generated Timetables")),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : files.isEmpty
              ? Center(
                  child: Text("No timetables found.\nTry generating one first."),
                )
              : RefreshIndicator(
                  onRefresh: fetchTimetableFiles,
                  child: ListView.builder(
                    itemCount: files.length,
                    itemBuilder: (context, index) {
                      final fileName = files[index];
                      return ListTile(
                        leading: Icon(
                          fileName.endsWith(".html")
                              ? Icons.web
                              : Icons.table_chart_outlined,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        title: Text(fileName),
                        trailing: Icon(Icons.download_for_offline_outlined),
                        onTap: () => downloadAndOpenFile(fileName),
                      );
                    },
                  ),
                ),
    );
  }
}
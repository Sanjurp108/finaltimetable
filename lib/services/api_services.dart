// lib/services/api_services.dart

import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:timeltableai/services/api_config.dart'; // <-- 1. IMPORT the new config file

class ApiService {
  // --- 2. REMOVE the old baseUrl definition ---
  // static final String baseUrl = Platform.isAndroid ? "http://10.0.2.2:8000" : "http://127.0.0.1:8000";

  static Future<ApiResponse> uploadAndPublishTimetable(File file) async {
    try {
      // --- 3. USE the centralized baseUrl ---
      var uri = Uri.parse("${ApiConfig.baseUrl}/generate-and-publish");
      var request = http.MultipartRequest("POST", uri);
      request.files.add(await http.MultipartFile.fromPath(
        "file",
        file.path,
      ));

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return ApiResponse(
          success: data["success"] ?? false,
          message: data["message"] ?? "No message received",
        );
      } else {
        return ApiResponse(
          success: false,
          message: "Server Error (${response.statusCode}): ${response.body}",
        );
      }
    } catch (e) {
      return ApiResponse(success: false, message: "Network Exception: $e");
    }
  }
}

class ApiResponse {
  final bool success;
  final String message;

  ApiResponse({
    required this.success,
    required this.message,
  });
}
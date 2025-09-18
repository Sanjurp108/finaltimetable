// lib/services/api_config.dart

import 'dart:io';

/// Central configuration for the API.
class ApiConfig {
  /// The base URL for the backend server.
  ///
  /// Uses 10.0.2.2 for Android emulators to connect to the host machine's localhost.
  /// Uses 127.0.0.1 for iOS simulators and other platforms.
  static final String baseUrl =
      Platform.isAndroid ? "http://10.0.2.2:8000" : "http://127.0.0.1:8000";
}
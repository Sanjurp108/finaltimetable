import 'dart:io' show File; // Only available on mobile/desktop
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';

class FileHelper {
  /// Opens file picker for CSV, PDF, TXT
  /// Returns `File` (mobile/desktop) or `PlatformFile` (web)
  static Future<dynamic> pickFile(BuildContext context) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv', 'pdf', 'txt'],
      );

      if (result != null) {
        if (kIsWeb) {
          // On web → return PlatformFile (has .bytes and .name)
          return result.files.single;
        } else {
          // On mobile/desktop → return dart:io File
          final path = result.files.single.path;
          if (path != null) return File(path);
        }
      }
      return null; // User canceled
    } catch (e) {
      print("File picking error: $e");
      return null;
    }
  }
}

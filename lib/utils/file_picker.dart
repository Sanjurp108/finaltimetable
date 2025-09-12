import 'dart:io';
import 'package:file_picker/file_picker.dart';

class FileHelper {
  /// Opens file picker for CSV, PDF, TXT
  static Future<File?> pickFile() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['csv', 'pdf', 'txt'],
      );

      if (result != null && result.files.single.path != null) {
        return File(result.files.single.path!);
      }
      return null; // User canceled
    } catch (e) {
      print("File picking error: $e");
      return null;
    }
  }
}

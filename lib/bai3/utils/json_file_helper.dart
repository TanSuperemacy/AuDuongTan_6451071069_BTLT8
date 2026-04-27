import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class JsonFileHelper {
  static Future<String> get _filePath async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/tasks_backup.json';
  }

  static Future<void> writeJson(List<Map<String, dynamic>> data) async {
    final path = await _filePath;
    final file = File(path);
    await file.writeAsString(jsonEncode(data));
  }

  static Future<List<Map<String, dynamic>>> readJson() async {
    final path = await _filePath;
    final file = File(path);
    if (!await file.exists()) return [];
    final content = await file.readAsString();
    final List decoded = jsonDecode(content);
    return decoded.cast<Map<String, dynamic>>();
  }

  static Future<String> getFilePath() => _filePath;
}

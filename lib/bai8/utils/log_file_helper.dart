import 'dart:io';
import 'package:path_provider/path_provider.dart';

class LogFileHelper {
  static Future<String> get _filePath async {
    final dir = await getApplicationDocumentsDirectory();
    return '${dir.path}/activity_log.txt';
  }

  /// Ghi thêm một dòng log vào file
  static Future<void> appendLog(String action, String time) async {
    final path = await _filePath;
    final file = File(path);
    final line = '[$time] $action\n';
    await file.writeAsString(line, mode: FileMode.append, flush: true);
  }

  /// Đọc toàn bộ nội dung file log
  static Future<String> readAll() async {
    final path = await _filePath;
    final file = File(path);
    if (!await file.exists()) return '(Chưa có log nào trong file)';
    final content = await file.readAsString();
    return content.isEmpty ? '(File log trống)' : content;
  }

  /// Xóa file log
  static Future<void> clear() async {
    final path = await _filePath;
    final file = File(path);
    if (await file.exists()) await file.writeAsString('');
  }

  static Future<String> getFilePath() => _filePath;
}

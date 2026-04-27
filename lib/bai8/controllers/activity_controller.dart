import 'package:intl/intl.dart';
import '../models/activity.dart';
import '../models/log_entry.dart';
import '../utils/bai8_database.dart';
import '../utils/log_file_helper.dart';

class ActivityController {
  final _db = Bai8Database.instance;

  String _now() => DateFormat('dd/MM/yyyy HH:mm:ss').format(DateTime.now());

  Future<void> _log(String action) async {
    final time = _now();
    // Ghi vào SQLite
    await _db.insertLog(LogEntry(action: action, time: time));
    // Ghi vào file text
    await LogFileHelper.appendLog(action, time);
  }

  // Activities
  Future<List<Activity>> getActivities() => _db.getActivities();

  Future<Activity> addActivity(String title, String description) async {
    final activity = await _db.insertActivity(
        Activity(title: title, description: description));
    await _log('THÊM: "$title"');
    return activity;
  }

  Future<void> updateActivity(Activity activity) async {
    await _db.updateActivity(activity);
    await _log('SỬA: "${activity.title}"');
  }

  Future<void> deleteActivity(int id, String title) async {
    await _db.deleteActivity(id);
    await _log('XÓA: "$title"');
  }

  // Logs
  Future<List<LogEntry>> getLogs() => _db.getLogs();

  Future<void> clearLogs() async {
    await _db.clearLogs();
    await LogFileHelper.clear();
  }

  Future<String> getFileLogContent() => LogFileHelper.readAll();
  Future<String> getLogFilePath() => LogFileHelper.getFilePath();
}

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/activity.dart';
import '../models/log_entry.dart';

class Bai8Database {
  static final Bai8Database instance = Bai8Database._init();
  static Database? _database;
  Bai8Database._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bai8.db');
    return _database!;
  }

  Future<Database> _initDB(String fp) async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(join(dbPath, fp), version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE activities (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      description TEXT NOT NULL
    )''');
    await db.execute('''CREATE TABLE logs (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      action TEXT NOT NULL,
      time TEXT NOT NULL
    )''');
  }

  // Activities
  Future<List<Activity>> getActivities() async {
    final db = await database;
    final r = await db.query('activities', orderBy: 'id DESC');
    return r.map((m) => Activity.fromMap(m)).toList();
  }

  Future<Activity> insertActivity(Activity a) async {
    final db = await database;
    final id = await db.insert('activities', a.toMap());
    return a.copyWith(id: id);
  }

  Future<int> updateActivity(Activity a) async {
    final db = await database;
    return db.update('activities', a.toMap(), where: 'id=?', whereArgs: [a.id]);
  }

  Future<int> deleteActivity(int id) async {
    final db = await database;
    return db.delete('activities', where: 'id=?', whereArgs: [id]);
  }

  // Logs
  Future<LogEntry> insertLog(LogEntry log) async {
    final db = await database;
    final id = await db.insert('logs', log.toMap());
    return LogEntry(id: id, action: log.action, time: log.time);
  }

  Future<List<LogEntry>> getLogs() async {
    final db = await database;
    final r = await db.query('logs', orderBy: 'id DESC');
    return r.map((m) => LogEntry.fromMap(m)).toList();
  }

  Future<void> clearLogs() async {
    final db = await database;
    await db.delete('logs');
  }
}

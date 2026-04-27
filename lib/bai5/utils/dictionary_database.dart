import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/word.dart';

class DictionaryDatabase {
  static final DictionaryDatabase instance = DictionaryDatabase._init();
  static Database? _database;
  DictionaryDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bai5.db');
    return _database!;
  }

  Future<Database> _initDB(String fp) async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(join(dbPath, fp), version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE dictionary (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      word TEXT NOT NULL,
      meaning TEXT NOT NULL
    )''');
  }

  Future<bool> isEmpty() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM dictionary');
    return (result.first['count'] as int) == 0;
  }

  Future<void> insertAll(List<Word> words) async {
    final db = await database;
    final batch = db.batch();
    for (final w in words) {
      batch.insert('dictionary', w.toMap());
    }
    await batch.commit(noResult: true);
  }

  Future<List<Word>> search(String query) async {
    final db = await database;
    final result = await db.query(
      'dictionary',
      where: 'word LIKE ?',
      whereArgs: ['%$query%'],
      limit: 30,
    );
    return result.map((m) => Word.fromMap(m)).toList();
  }
}

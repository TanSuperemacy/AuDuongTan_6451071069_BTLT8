import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/image_item.dart';

class ImageDatabase {
  static final ImageDatabase instance = ImageDatabase._init();
  static Database? _database;
  ImageDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bai6.db');
    return _database!;
  }

  Future<Database> _initDB(String fp) async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(join(dbPath, fp), version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE images (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      path TEXT NOT NULL
    )''');
  }

  Future<ImageItem> insert(ImageItem img) async {
    final db = await database;
    final id = await db.insert('images', img.toMap());
    return ImageItem(id: id, path: img.path);
  }

  Future<List<ImageItem>> getAll() async {
    final db = await database;
    final result = await db.query('images', orderBy: 'id DESC');
    return result.map((m) => ImageItem.fromMap(m)).toList();
  }

  Future<int> delete(int id) async {
    final db = await database;
    return db.delete('images', where: 'id=?', whereArgs: [id]);
  }
}

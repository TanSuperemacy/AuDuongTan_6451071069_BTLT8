import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/category.dart';
import '../models/categorized_note.dart';

class Bai2Database {
  static final Bai2Database instance = Bai2Database._init();
  static Database? _database;

  Bai2Database._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bai2.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE categories (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )
    ''');
    await db.execute('''
      CREATE TABLE notes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        content TEXT NOT NULL,
        categoryId INTEGER NOT NULL,
        FOREIGN KEY (categoryId) REFERENCES categories(id)
      )
    ''');
    // Seed default categories
    await db.insert('categories', {'name': 'Cá nhân'});
    await db.insert('categories', {'name': 'Công việc'});
    await db.insert('categories', {'name': 'Học tập'});
  }

  // Categories
  Future<List<Category>> getAllCategories() async {
    final db = await database;
    final result = await db.query('categories');
    return result.map((m) => Category.fromMap(m)).toList();
  }

  Future<Category> insertCategory(Category cat) async {
    final db = await database;
    final id = await db.insert('categories', cat.toMap());
    return Category(id: id, name: cat.name);
  }

  // Notes
  Future<List<CategorizedNote>> getNotes({int? categoryId}) async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT notes.*, categories.name AS categoryName
      FROM notes
      LEFT JOIN categories ON notes.categoryId = categories.id
      ${categoryId != null ? 'WHERE notes.categoryId = ?' : ''}
      ORDER BY notes.id DESC
    ''', categoryId != null ? [categoryId] : []);
    return result.map((m) => CategorizedNote.fromMap(m)).toList();
  }

  Future<CategorizedNote> insertNote(CategorizedNote note) async {
    final db = await database;
    final id = await db.insert('notes', note.toMap());
    return note.copyWith(id: id);
  }

  Future<int> updateNote(CategorizedNote note) async {
    final db = await database;
    return db.update('notes', note.toMap(), where: 'id = ?', whereArgs: [note.id]);
  }

  Future<int> deleteNote(int id) async {
    final db = await database;
    return db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}

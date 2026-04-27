import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/expense.dart';
import '../models/expense_category.dart';

class ExpenseDatabase {
  static final ExpenseDatabase instance = ExpenseDatabase._init();
  static Database? _database;
  ExpenseDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('bai4.db');
    return _database!;
  }

  Future<Database> _initDB(String fp) async {
    final dbPath = await getDatabasesPath();
    return await openDatabase(join(dbPath, fp), version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE categories (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL
    )''');
    await db.execute('''CREATE TABLE expenses (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      amount REAL NOT NULL,
      note TEXT NOT NULL,
      categoryId INTEGER NOT NULL,
      FOREIGN KEY (categoryId) REFERENCES categories(id)
    )''');
    // Seed
    for (final name in ['Ăn uống', 'Di chuyển', 'Mua sắm', 'Giải trí']) {
      await db.insert('categories', {'name': name});
    }
  }

  Future<List<ExpenseCategory>> getCategories() async {
    final db = await database;
    final result = await db.query('categories');
    return result.map((m) => ExpenseCategory.fromMap(m)).toList();
  }

  Future<ExpenseCategory> insertCategory(ExpenseCategory cat) async {
    final db = await database;
    final id = await db.insert('categories', cat.toMap());
    return ExpenseCategory(id: id, name: cat.name);
  }

  Future<List<Expense>> getExpenses() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT expenses.*, categories.name AS categoryName
      FROM expenses LEFT JOIN categories ON expenses.categoryId = categories.id
      ORDER BY expenses.id DESC
    ''');
    return result.map((m) => Expense.fromMap(m)).toList();
  }

  Future<List<ExpenseCategory>> getCategoryTotals() async {
    final db = await database;
    final result = await db.rawQuery('''
      SELECT categories.id, categories.name, COALESCE(SUM(expenses.amount),0) AS total
      FROM categories LEFT JOIN expenses ON expenses.categoryId = categories.id
      GROUP BY categories.id
    ''');
    return result.map((m) => ExpenseCategory.fromMap(m)).toList();
  }

  Future<Expense> insertExpense(Expense e) async {
    final db = await database;
    final id = await db.insert('expenses', e.toMap());
    return e.copyWith(id: id);
  }

  Future<int> updateExpense(Expense e) async {
    final db = await database;
    return db.update('expenses', e.toMap(), where: 'id=?', whereArgs: [e.id]);
  }

  Future<int> deleteExpense(int id) async {
    final db = await database;
    return db.delete('expenses', where: 'id=?', whereArgs: [id]);
  }
}

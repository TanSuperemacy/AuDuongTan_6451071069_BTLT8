import '../models/expense.dart';
import '../models/expense_category.dart';
import '../utils/expense_database.dart';

class ExpenseController {
  final _db = ExpenseDatabase.instance;

  Future<List<ExpenseCategory>> getCategories() => _db.getCategories();
  Future<ExpenseCategory> addCategory(String name) =>
      _db.insertCategory(ExpenseCategory(name: name));
  Future<List<Expense>> getExpenses() => _db.getExpenses();
  Future<List<ExpenseCategory>> getCategoryTotals() => _db.getCategoryTotals();
  Future<Expense> addExpense(double amount, String note, int catId) =>
      _db.insertExpense(Expense(amount: amount, note: note, categoryId: catId));
  Future<void> updateExpense(Expense e) => _db.updateExpense(e);
  Future<void> deleteExpense(int id) => _db.deleteExpense(id);
}

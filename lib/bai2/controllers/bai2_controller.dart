import '../models/category.dart';
import '../models/categorized_note.dart';
import '../utils/bai2_database.dart';

class Bai2Controller {
  final _db = Bai2Database.instance;

  Future<List<Category>> getCategories() => _db.getAllCategories();

  Future<Category> addCategory(String name) =>
      _db.insertCategory(Category(name: name));

  Future<List<CategorizedNote>> getNotes({int? categoryId}) =>
      _db.getNotes(categoryId: categoryId);

  Future<CategorizedNote> addNote(String title, String content, int categoryId) =>
      _db.insertNote(CategorizedNote(title: title, content: content, categoryId: categoryId));

  Future<void> updateNote(CategorizedNote note) => _db.updateNote(note);

  Future<void> deleteNote(int id) => _db.deleteNote(id);
}

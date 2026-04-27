import '../models/task.dart';
import '../utils/task_database.dart';
import '../utils/json_file_helper.dart';

class TaskController {
  final _db = TaskDatabase.instance;

  Future<List<Task>> getTasks() => _db.getAll();

  Future<Task> addTask(String title) => _db.insert(Task(title: title));

  Future<void> toggleDone(Task task) =>
      _db.update(task.copyWith(isDone: !task.isDone));

  Future<void> deleteTask(int id) => _db.delete(id);

  Future<String> exportToJson() async {
    final tasks = await _db.getAll();
    final data = tasks.map((t) => t.toJson()).toList();
    await JsonFileHelper.writeJson(data);
    return await JsonFileHelper.getFilePath();
  }

  Future<int> importFromJson() async {
    final data = await JsonFileHelper.readJson();
    if (data.isEmpty) return 0;
    final tasks = data.map((m) => Task.fromJson(m)).toList();
    await _db.clearAll();
    await _db.insertAll(tasks);
    return tasks.length;
  }
}

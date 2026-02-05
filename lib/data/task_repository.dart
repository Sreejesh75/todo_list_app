import 'package:hive/hive.dart';
import 'package:todo_list_app/data/task_model.dart';

class TaskRepository {
  late final Box<Task> _box;

  TaskRepository() {
    _box = Hive.box<Task>('tasks');
  }

  Future<List<Task>> getTasks() async {
    return _box.values.toList();
  }

  Future<void> addTask(Task task) async {
    await _box.put(task.id, task);
  }

  Future<void> updateTask(Task task) async {
    await _box.put(task.id, task);
  }

  Future<void> deleteTask(String id) async {
    await _box.delete(id);
  }
}

import 'package:app/data/models/task.dart';
import 'package:app/data/datasources/task_api.dart';

class TaskRepository {
  final TaskApi _api;

  TaskRepository(this._api);

  Future<List<Task>> getTasks() => _api.getTasks();

  Future<void> addTask(String title) => _api.addTask(title);

  Future<void> updateTask(int id, bool completed) =>
      _api.updateTask(id, completed);

  Future<void> deleteTask(int id) => _api.deleteTask(id);
}

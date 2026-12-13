import 'package:app/model/task_model.dart';
import 'package:app/servers/sto_srever.dart';

class TasksRepository {
  final StoServer _server;

  TasksRepository(this._server);

  Future<List<TaskModel>> getTasks() => _server.getTasks();

  Future<void> addTask(String title) => _server.addTask(title);

  Future<void> updateTask(int id, bool completed) =>
      _server.updateTask(id, completed);

  Future<void> deleteTask(int id) => _server.deleteTask(id);
}

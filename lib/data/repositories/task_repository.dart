import 'dart:async';

import 'package:app/data/local/task_cache.dart';
import 'package:app/data/models/task.dart';
import 'package:app/data/servers/task_api.dart';
import 'package:http/http.dart' as http;

class TaskRepository {
  TaskRepository(this._api, {TaskCache? cache}) : _cache = cache ?? TaskCache();

  final TaskApi _api;
  final TaskCache _cache;

  Future<List<Task>?> getCachedTasks() => _cache.readTasks();

  Future<List<Task>> refreshTasks() async {
    final tasks = await _api.getTasks();
    await _cache.saveTasks(tasks);
    return tasks;
  }

  Future<List<Task>> getTasks() async {
    try {
      return await refreshTasks();
    } on ApiException catch (error, stackTrace) {
      return _readCacheOrRethrow(error, stackTrace);
    } on http.ClientException catch (error, stackTrace) {
      return _readCacheOrRethrow(error, stackTrace);
    } on TimeoutException catch (error, stackTrace) {
      return _readCacheOrRethrow(error, stackTrace);
    }
  }

  Future<List<Task>> _readCacheOrRethrow(
    Object error,
    StackTrace stackTrace,
  ) async {
    final cachedTasks = await _cache.readTasks();
    if (cachedTasks != null) return cachedTasks;
    Error.throwWithStackTrace(error, stackTrace);
  }

  Future<void> addTask(String title) => _api.addTask(title);

  Future<void> updateTask(int id, bool completed) =>
      _api.updateTask(id, completed);

  Future<void> deleteTask(int id) => _api.deleteTask(id);
}

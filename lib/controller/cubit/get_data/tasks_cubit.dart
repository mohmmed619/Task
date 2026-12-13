import 'dart:async';
import 'dart:convert';

import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/model/task_model.dart';
import 'package:app/widgets/task_filter_tabs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;

class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(TasksLoading()) {
    loadTasks();
  }

  static const _url = 'https://dummyjson.com/todos';
  static const _timeout = Duration(seconds: 8);

  TasksLoaded? get _loaded {
    final s = state;
    return s is TasksLoaded && s is! TasksDeleting ? s : null;
  }

  Future<void> addTask(String title) async {
    final s = state;
    if (s is! TasksLoaded) return;

    final task = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
    );
    emit(s.copyWith(tasks: [task, ...s.tasks]));

    try {
      final res = await http
          .post(
            Uri.parse('$_url/add'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'todo': title, 'completed': false, 'userId': 1}),
          )
          .timeout(_timeout);
      if (res.statusCode != 200 && res.statusCode != 201) throw Exception();
    } catch (_) {
      final cur = state;
      if (cur is! TasksLoaded) return;
      emit(
        cur.copyWith(tasks: cur.tasks.where((t) => t.id != task.id).toList()),
      );
    }
  }

  Future<void> loadTasks() async {
    emit(TasksLoading());
    try {
      final res = await http.get(Uri.parse(_url)).timeout(_timeout);

      if (res.statusCode != 200) {
        emit(TasksFailure('Server error (${res.statusCode})'));
        return;
      }

      final data = jsonDecode(res.body)['todos'] as List;
      emit(TasksLoaded(data.map((e) => TaskModel.fromJson(e)).toList()));
    } on TimeoutException {
      emit(TasksFailure('Connection timed out. Check your internet'));
    } catch (_) {
      emit(TasksFailure('Check your connection and try again'));
    }
  }

  void toggleTask(int id) {
    final s = _loaded;
    if (s == null) return;
    emit(
      s.copyWith(
        tasks: s.tasks
            .map(
              (t) => t.id == id ? t.copyWith(isCompleted: !t.isCompleted) : t,
            )
            .toList(),
      ),
    );
  }

  Future<void> deleteTask(int id) async {
    final s = _loaded;
    if (s == null || !s.tasks.any((t) => t.id == id)) return;

    TasksDeleteFailure failure(String message) => TasksDeleteFailure(
      s.tasks,
      taskId: id,
      message: message,
      query: s.query,
      filter: s.filter,
    );

    emit(TasksDeleting(s.tasks, taskId: id, query: s.query, filter: s.filter));

    try {
      final res = await http.delete(Uri.parse('$_url/$id')).timeout(_timeout);

      if (res.statusCode < 200 || res.statusCode >= 300) {
        emit(failure('Could not delete task (${res.statusCode})'));
        return;
      }

      emit(
        TasksDeleteSuccess(
          s.tasks.where((t) => t.id != id).toList(),
          taskId: id,
          query: s.query,
          filter: s.filter,
        ),
      );
    } on TimeoutException {
      emit(failure('Deleting the task timed out. Check your internet'));
    } catch (e) {
      emit(failure('Could not delete task: $e'));
    }
  }

  void changeQuery(String query) {
    final s = _loaded;
    if (s != null) emit(s.copyWith(query: query));
  }

  void changeFilter(TaskFilter filter) {
    final s = _loaded;
    if (s != null) emit(s.copyWith(filter: filter));
  }
}

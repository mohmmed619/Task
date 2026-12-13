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
            Uri.parse('https://dummyjson.com/todos/add'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'todo': title, 'completed': false, 'userId': 1}),
          )
          .timeout(const Duration(seconds: 8));
      if (res.statusCode != 201 && res.statusCode != 200) throw Exception();
    } catch (e) {
      final current = state;
      if (current is! TasksLoaded) return;
      emit(
        current.copyWith(
          tasks: current.tasks.where((t) => t.id != task.id).toList(),
        ),
      );
    }
  }

  Future<void> loadTasks() async {
    emit(TasksLoading());
    try {
      final res = await http
          .get(Uri.parse('https://dummyjson.com/todos'))
          .timeout(const Duration(seconds: 8));

      if (res.statusCode != 200) {
        emit(TasksFailure('Server error (${res.statusCode})'));
        return;
      }

      final data = jsonDecode(res.body)['todos'] as List;
      emit(TasksLoaded(data.map((e) => TaskModel.fromJson(e)).toList()));
    } on TimeoutException {
      emit(TasksFailure('Connection timed out. Check your internet'));
    } catch (e) {
      emit(TasksFailure('Check your connection and try again'));
    }
  }

  void toggleTask(int id) {
    final s = state;
    if (s is! TasksLoaded || s is TasksDeleting) return;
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
    final s = state;
    if (s is! TasksLoaded || s is TasksDeleting) return;
    if (!s.tasks.any((task) => task.id == id)) return;

    emit(TasksDeleting(s.tasks, taskId: id, query: s.query, filter: s.filter));

    try {
      final response = await http
          .delete(Uri.parse('https://dummyjson.com/todos/$id'))
          .timeout(const Duration(seconds: 8));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        emit(
          TasksDeleteFailure(
            s.tasks,
            taskId: id,
            message: 'Could not delete task (${response.statusCode})',
            query: s.query,
            filter: s.filter,
          ),
        );
        return;
      }

      emit(
        TasksDeleteSuccess(
          s.tasks.where((task) => task.id != id).toList(),
          taskId: id,
          query: s.query,
          filter: s.filter,
        ),
      );
    } on TimeoutException {
      emit(
        TasksDeleteFailure(
          s.tasks,
          taskId: id,
          message: 'Deleting the task timed out. Check your internet',
          query: s.query,
          filter: s.filter,
        ),
      );
    } catch (error) {
      emit(
        TasksDeleteFailure(
          s.tasks,
          taskId: id,
          message: 'Could not delete task: $error',
          query: s.query,
          filter: s.filter,
        ),
      );
    }
  }

  void changeQuery(String query) {
    final s = state;
    if (s is! TasksLoaded || s is TasksDeleting) return;
    emit(s.copyWith(query: query));
  }

  void changeFilter(TaskFilter filter) {
    final s = state;
    if (s is! TasksLoaded || s is TasksDeleting) return;
    emit(s.copyWith(filter: filter));
  }
}

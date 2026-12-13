import 'package:app/model/task_model.dart';
import 'package:app/widgets/task_filter_tabs.dart';

abstract class TasksState {}

class TasksLoading extends TasksState {}

class TasksFailure extends TasksState {
  final String message;
  TasksFailure(this.message);
}

class TasksLoaded extends TasksState {
  final List<TaskModel> tasks;
  final String query;
  final TaskFilter filter;

  TasksLoaded(this.tasks, {this.query = '', this.filter = TaskFilter.all});

  int get doneCount => tasks.where((t) => t.isCompleted).length;

  List<TaskModel> get visible => tasks.where((t) {
    final matchQuery = t.title.toLowerCase().contains(query.toLowerCase());
    final matchFilter = switch (filter) {
      TaskFilter.all => true,
      TaskFilter.pending => !t.isCompleted,
      TaskFilter.completed => t.isCompleted,
    };
    return matchQuery && matchFilter;
  }).toList();

  TasksLoaded copyWith({
    List<TaskModel>? tasks,
    String? query,
    TaskFilter? filter,
  }) {
    return TasksLoaded(
      tasks ?? this.tasks,
      query: query ?? this.query,
      filter: filter ?? this.filter,
    );
  }
}

class TasksDeleting extends TasksLoaded {
  final int taskId;

  TasksDeleting(
    List<TaskModel> tasks, {
    required this.taskId,
    String query = '',
    TaskFilter filter = TaskFilter.all,
  }) : super(tasks, query: query, filter: filter);
}

class TasksDeleteSuccess extends TasksLoaded {
  final int taskId;

  TasksDeleteSuccess(
    List<TaskModel> tasks, {
    required this.taskId,
    String query = '',
    TaskFilter filter = TaskFilter.all,
  }) : super(tasks, query: query, filter: filter);
}

class TasksDeleteFailure extends TasksLoaded {
  final int taskId;
  final String message;

  TasksDeleteFailure(
    List<TaskModel> tasks, {
    required this.taskId,
    required this.message,
    String query = '',
    TaskFilter filter = TaskFilter.all,
  }) : super(tasks, query: query, filter: filter);
}

import 'package:app/data/models/task.dart';
import 'package:app/presentation/widgets/tasks/task_filters.dart';

abstract class TasksState {}

class TasksLoading extends TasksState {}

class TasksFailure extends TasksState {
  final String message;
  TasksFailure(this.message);
}

class TasksLoaded extends TasksState {
  final List<Task> tasks;
  final String query;
  final TaskFilter filter;

  TasksLoaded(this.tasks, {this.query = '', this.filter = TaskFilter.all});

  int get completedCount => tasks.where((task) => task.isCompleted).length;

  List<Task> get filteredTasks => tasks.where((task) {
    final matchQuery = task.title.toLowerCase().contains(query.toLowerCase());
    final matchFilter = switch (filter) {
      TaskFilter.all => true,
      TaskFilter.pending => !task.isCompleted,
      TaskFilter.completed => task.isCompleted,
    };
    return matchQuery && matchFilter;
  }).toList();

  TasksLoaded copyWith({
    List<Task>? tasks,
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
    List<Task> tasks, {
    required this.taskId,
    String query = '',
    TaskFilter filter = TaskFilter.all,
  }) : super(tasks, query: query, filter: filter);
}

class TasksDeleteSuccess extends TasksLoaded {
  final int taskId;

  TasksDeleteSuccess(
    List<Task> tasks, {
    required this.taskId,
    String query = '',
    TaskFilter filter = TaskFilter.all,
  }) : super(tasks, query: query, filter: filter);
}

class TasksDeleteFailure extends TasksLoaded {
  final int taskId;
  final String message;

  TasksDeleteFailure(
    List<Task> tasks, {
    required this.taskId,
    required this.message,
    String query = '',
    TaskFilter filter = TaskFilter.all,
  }) : super(tasks, query: query, filter: filter);
}

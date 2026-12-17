import 'package:app/data/models/task.dart';
import 'package:app/presentation/widgets/tasks/task_filters.dart';
import 'package:equatable/equatable.dart';

abstract class TasksState extends Equatable {}

class TasksLoading extends TasksState {
  @override
  List<Object?> get props => [];
}

class TasksFailure extends TasksState {
  final String message;

  TasksFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class TasksLoaded extends TasksState {
  final List<Task> tasks;
  final String query;
  final TaskFilter filter;

  TasksLoaded(this.tasks, {this.query = '', this.filter = TaskFilter.all});

  @override
  List<Object?> get props => [tasks, query, filter];

  int get completedCount => tasks.where((task) => task.isCompleted).length;

  List<Task> get filteredTasks => tasks.where((task) {
    final matchesQuery = task.title.toLowerCase().contains(query.toLowerCase());
    final matchesFilter = switch (filter) {
      TaskFilter.all => true,
      TaskFilter.pending => !task.isCompleted,
      TaskFilter.completed => task.isCompleted,
    };
    return matchesQuery && matchesFilter;
  }).toList();

  TasksLoaded copyWith({List<Task>? tasks, String? query, TaskFilter? filter}) {
    return TasksLoaded(
      tasks ?? this.tasks,
      query: query ?? this.query,
      filter: filter ?? this.filter,
    );
  }
}

class TasksDeleting extends TasksLoaded {
  final int taskId;

  TasksDeleting(super.tasks, {required this.taskId, super.query, super.filter});

  @override
  List<Object?> get props => [...super.props, taskId];
}

class TasksDeleteSuccess extends TasksLoaded {
  final int taskId;

  TasksDeleteSuccess(
    super.tasks, {
    required this.taskId,
    super.query,
    super.filter,
  });

  @override
  List<Object?> get props => [...super.props, taskId];
}

class TasksDeleteFailure extends TasksLoaded {
  final int taskId;
  final String message;

  TasksDeleteFailure(
    super.tasks, {
    required this.taskId,
    required this.message,
    super.query,
    super.filter,
  });

  @override
  List<Object?> get props => [...super.props, taskId, message];
}

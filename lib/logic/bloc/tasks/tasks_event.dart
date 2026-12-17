import 'package:app/presentation/widgets/tasks/task_filters.dart';
import 'package:equatable/equatable.dart';

abstract class TasksEvent extends Equatable {
  const TasksEvent();
}

class LoadTasks extends TasksEvent {
  const LoadTasks();

  @override
  List<Object?> get props => [];
}

class AddTask extends TasksEvent {
  final String title;

  const AddTask(this.title);

  @override
  List<Object?> get props => [title];
}

class ToggleTask extends TasksEvent {
  final int id;

  const ToggleTask(this.id);

  @override
  List<Object?> get props => [id];
}

class DeleteTask extends TasksEvent {
  final int id;

  const DeleteTask(this.id);

  @override
  List<Object?> get props => [id];
}

class ChangeQuery extends TasksEvent {
  final String query;

  const ChangeQuery(this.query);

  @override
  List<Object?> get props => [query];
}

class ChangeFilter extends TasksEvent {
  final TaskFilter filter;

  const ChangeFilter(this.filter);

  @override
  List<Object?> get props => [filter];
}

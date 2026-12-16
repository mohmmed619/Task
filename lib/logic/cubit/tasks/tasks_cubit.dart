import 'package:app/logic/cubit/tasks/tasks_state.dart';
import 'package:app/data/models/task.dart';
import 'package:app/data/repositories/task_repository.dart';
import 'package:app/data/datasources/task_api.dart';
import 'package:app/presentation/widgets/tasks/task_filters.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(TasksLoading()) {
    loadTasks();
  }

  final _repository = TaskRepository(TaskApi());

  TasksLoaded? get _loadedState {
    final loadedState = state;
    return loadedState is TasksLoaded && loadedState is! TasksDeleting
        ? loadedState
        : null;
  }

  Future<void> loadTasks() async {
    emit(TasksLoading());
    try {
      emit(TasksLoaded(await _repository.getTasks()));
    } catch (_) {
      emit(TasksFailure('Check your connection and try again'));
    }
  }

  Future<void> addTask(String title) async {
    final loadedState = _loadedState;
    if (loadedState == null) return;

    final task = Task(id: DateTime.now().millisecondsSinceEpoch, title: title);
    emit(loadedState.copyWith(tasks: [task, ...loadedState.tasks]));

    try {
      await _repository.addTask(title);
    } catch (_) {
      final latestState = _loadedState;
      if (latestState == null) return;
      emit(
        latestState.copyWith(
          tasks: latestState.tasks
              .where((existingTask) => existingTask.id != task.id)
              .toList(),
        ),
      );
    }
  }

  void toggleTask(int id) {
    final loadedState = _loadedState;
    if (loadedState == null) return;
    emit(
      loadedState.copyWith(
        tasks: loadedState.tasks
            .map(
              (task) => task.id == id
                  ? task.copyWith(isCompleted: !task.isCompleted)
                  : task,
            )
            .toList(),
      ),
    );
  }

  Future<void> deleteTask(int id) async {
    final loadedState = _loadedState;
    if (loadedState == null || !loadedState.tasks.any((task) => task.id == id))
      return;

    emit(
      TasksDeleting(
        loadedState.tasks,
        taskId: id,
        query: loadedState.query,
        filter: loadedState.filter,
      ),
    );

    try {
      await _repository.deleteTask(id);
      emit(
        TasksDeleteSuccess(
          loadedState.tasks.where((task) => task.id != id).toList(),
          taskId: id,
          query: loadedState.query,
          filter: loadedState.filter,
        ),
      );
    } catch (_) {
      emit(
        TasksDeleteFailure(
          loadedState.tasks,
          taskId: id,
          message: 'Could not delete task. Check your connection',
          query: loadedState.query,
          filter: loadedState.filter,
        ),
      );
    }
  }

  void changeQuery(String query) {
    final loadedState = _loadedState;
    if (loadedState != null) emit(loadedState.copyWith(query: query));
  }

  void changeFilter(TaskFilter filter) {
    final loadedState = _loadedState;
    if (loadedState != null) emit(loadedState.copyWith(filter: filter));
  }
}

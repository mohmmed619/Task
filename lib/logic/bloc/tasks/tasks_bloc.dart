import 'package:app/data/models/task.dart';
import 'package:app/data/repositories/task_repository.dart';
import 'package:app/data/servers/task_api.dart';
import 'package:app/logic/bloc/tasks/tasks_event.dart';
import 'package:app/logic/bloc/tasks/tasks_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TasksBloc extends Bloc<TasksEvent, TasksState> {
  TasksBloc() : super(TasksLoading()) {
    on<LoadTasks>(_loadTasks);
    on<AddTask>(_addTask);
    on<ToggleTask>(_toggleTask);
    on<DeleteTask>(_deleteTask);
    on<ChangeQuery>(_changeQuery);
    on<ChangeFilter>(_changeFilter);
    add(const LoadTasks());
  }

  final _repository = TaskRepository(TaskApi());

  TasksLoaded? get _loadedState {
    final currentState = state;
    return currentState is TasksLoaded && currentState is! TasksDeleting
        ? currentState
        : null;
  }

  Future<void> _loadTasks(LoadTasks event, Emitter<TasksState> emit) async {
    List<Task>? cachedTasks;
    try {
      cachedTasks = await _repository.getCachedTasks();
    } catch (_) {
      cachedTasks = null;
    }

    if (cachedTasks == null) {
      emit(TasksLoading());
    } else {
      emit(TasksLoaded(cachedTasks));
    }

    try {
      emit(TasksLoaded(await _repository.refreshTasks()));
    } catch (_) {
      if (cachedTasks == null) {
        emit(TasksFailure('Check your connection and try again'));
      }
    }
  }

  Future<void> _addTask(AddTask event, Emitter<TasksState> emit) async {
    final loadedState = _loadedState;
    if (loadedState == null) return;

    final task = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      title: event.title,
    );
    emit(loadedState.copyWith(tasks: [task, ...loadedState.tasks]));

    try {
      await _repository.addTask(event.title);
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

  void _toggleTask(ToggleTask event, Emitter<TasksState> emit) {
    final loadedState = _loadedState;
    if (loadedState == null) return;

    emit(
      loadedState.copyWith(
        tasks: loadedState.tasks
            .map(
              (task) => task.id == event.id
                  ? task.copyWith(isCompleted: !task.isCompleted)
                  : task,
            )
            .toList(),
      ),
    );
  }

  Future<void> _deleteTask(DeleteTask event, Emitter<TasksState> emit) async {
    final loadedState = _loadedState;
    if (loadedState == null ||
        !loadedState.tasks.any((task) => task.id == event.id)) {
      return;
    }

    emit(
      TasksDeleting(
        loadedState.tasks,
        taskId: event.id,
        query: loadedState.query,
        filter: loadedState.filter,
      ),
    );

    try {
      await _repository.deleteTask(event.id);
      emit(
        TasksDeleteSuccess(
          loadedState.tasks.where((task) => task.id != event.id).toList(),
          taskId: event.id,
          query: loadedState.query,
          filter: loadedState.filter,
        ),
      );
    } catch (_) {
      emit(
        TasksDeleteFailure(
          loadedState.tasks,
          taskId: event.id,
          message: 'Could not delete task. Check your connection',
          query: loadedState.query,
          filter: loadedState.filter,
        ),
      );
    }
  }

  void _changeQuery(ChangeQuery event, Emitter<TasksState> emit) {
    final loadedState = _loadedState;
    if (loadedState != null) {
      emit(loadedState.copyWith(query: event.query));
    }
  }

  void _changeFilter(ChangeFilter event, Emitter<TasksState> emit) {
    final loadedState = _loadedState;
    if (loadedState != null) {
      emit(loadedState.copyWith(filter: event.filter));
    }
  }
}

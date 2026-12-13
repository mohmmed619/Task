import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/model/task_model.dart';
import 'package:app/repository/tasks_repository.dart';
import 'package:app/servers/sto_srever.dart';
import 'package:app/widgets/task_filter_tabs.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(TasksLoading()) {
    loadTasks();
  }

  final repo = TasksRepository(StoServer());

  TasksLoaded? get _loaded {
    final s = state;
    return s is TasksLoaded && s is! TasksDeleting ? s : null;
  }

  Future<void> loadTasks() async {
    emit(TasksLoading());
    try {
      emit(TasksLoaded(await repo.getTasks()));
    } catch (_) {
      emit(TasksFailure('Check your connection and try again'));
    }
  }

  Future<void> addTask(String title) async {
    final s = _loaded;
    if (s == null) return;

    final task = TaskModel(
      id: DateTime.now().millisecondsSinceEpoch,
      title: title,
    );
    emit(s.copyWith(tasks: [task, ...s.tasks]));

    try {
      await repo.addTask(title);
    } catch (_) {
      final cur = _loaded;
      if (cur == null) return;
      emit(
        cur.copyWith(tasks: cur.tasks.where((t) => t.id != task.id).toList()),
      );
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

    emit(TasksDeleting(s.tasks, taskId: id, query: s.query, filter: s.filter));

    try {
      await repo.deleteTask(id);
      emit(
        TasksDeleteSuccess(
          s.tasks.where((t) => t.id != id).toList(),
          taskId: id,
          query: s.query,
          filter: s.filter,
        ),
      );
    } catch (_) {
      emit(
        TasksDeleteFailure(
          s.tasks,
          taskId: id,
          message: 'Could not delete task. Check your connection',
          query: s.query,
          filter: s.filter,
        ),
      );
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

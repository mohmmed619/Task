import 'package:app/logic/bloc/tasks/tasks_bloc.dart';
import 'package:app/logic/bloc/tasks/tasks_event.dart';
import 'package:app/logic/bloc/tasks/tasks_state.dart';
import 'package:app/presentation/dialogs/delete_task_dialog.dart';
import 'package:app/presentation/widgets/tasks/add_task_action.dart';
import 'package:app/presentation/widgets/tasks/task_filters.dart';
import 'package:app/presentation/widgets/tasks/task_list.dart';
import 'package:app/presentation/widgets/tasks/task_controls.dart';
import 'package:app/presentation/widgets/tasks/task_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MobileHome extends StatefulWidget {
  const MobileHome({super.key});

  @override
  State<MobileHome> createState() => _MobileHomeState();
}

class _MobileHomeState extends State<MobileHome> {
  final _searchController = TextEditingController();
  final _newTaskController = TextEditingController();
  @override
  void dispose() {
    _searchController.dispose();
    _newTaskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<TasksBloc, TasksState>(
            builder: (context, state) {
              final tasksBloc = context.read<TasksBloc>();
              final loadedTasks = state is TasksLoaded ? state : null;
              final tasks = loadedTasks?.filteredTasks ?? [];

              return Column(
                children: [
                  const TaskHeader(),
                  const SizedBox(height: 16),
                  TaskControls(
                    completedCount: loadedTasks?.completedCount ?? 0,
                    totalCount: loadedTasks?.tasks.length ?? 0,
                    selectedFilter: loadedTasks?.filter ?? TaskFilter.all,
                    searchController: _searchController,
                    onSearchChanged: (query) =>
                        tasksBloc.add(ChangeQuery(query)),
                    onFilterChanged: (filter) =>
                        tasksBloc.add(ChangeFilter(filter)),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: TaskList(
                      state: state,
                      tasks: tasks,
                      onRetry: () => tasksBloc.add(const LoadTasks()),
                      onClearSearch: () {
                        _searchController.clear();
                        tasksBloc.add(const ChangeQuery(''));
                      },
                      onToggle: (task) => tasksBloc.add(ToggleTask(task.id)),
                      onDelete: (task) {
                        showDeleteTaskDialog(
                          context,
                          task.id,
                          task.title,
                          onDelete: () => tasksBloc.add(DeleteTask(task.id)),
                        );
                      },
                    ),
                  ),
                  AddTaskAction(
                    label: 'Add',
                    controller: _newTaskController,
                    onSave: (title) => tasksBloc.add(AddTask(title)),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

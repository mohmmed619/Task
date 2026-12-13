import 'package:app/controller/cubit/get_data/tasks_cubit.dart';
import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/dialogs/delete_task_dialog.dart';
import 'package:app/widgets/add_task_action.dart';
import 'package:app/widgets/task_filters.dart';
import 'package:app/widgets/task_list.dart';
import 'package:app/widgets/task_controls.dart';
import 'package:app/widgets/task_header.dart';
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
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: BlocBuilder<TasksCubit, TasksState>(
            builder: (context, state) {
              final tasksCubit = context.read<TasksCubit>();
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
                    onSearchChanged: tasksCubit.changeQuery,
                    onFilterChanged: tasksCubit.changeFilter,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: TaskList(
                      state: state,
                      tasks: tasks,
                      onRetry: tasksCubit.loadTasks,
                      onClearSearch: () {
                        _searchController.clear();
                        tasksCubit.changeQuery('');
                      },
                      onToggle: (task) => tasksCubit.toggleTask(task.id),
                      onDelete: (task) {
                        showDeleteTaskDialog(
                          context,
                          task.id,
                          task.title,
                          onDelete: () => tasksCubit.deleteTask(task.id),
                        );
                      },
                    ),
                  ),
                  AddTaskAction(
                    label: 'Add',
                    controller: _newTaskController,
                    onSave: tasksCubit.addTask,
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

import 'package:app/controller/cubit/get_data/tasks_cubit.dart';
import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/functions/delete_task_dialog.dart';
import 'package:app/widgets/task_add_action.dart';
import 'package:app/widgets/task_filter_tabs.dart';
import 'package:app/widgets/task_list_section.dart';
import 'package:app/widgets/task_controls_section.dart';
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
  final _taskController = TextEditingController();
  @override
  void dispose() {
    _searchController.dispose();
    _taskController.dispose();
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
              final cubit = context.read<TasksCubit>();
              final loaded = state is TasksLoaded ? state : null;
              final tasks = loaded?.visible ?? [];

              return Column(
                children: [
                  const TaskHeader(),
                  const SizedBox(height: 16),
                  TaskControlsSection(
                    done: loaded?.doneCount ?? 0,
                    total: loaded?.tasks.length ?? 0,
                    selectedFilter: loaded?.filter ?? TaskFilter.all,
                    searchController: _searchController,
                    onSearchChanged: cubit.changeQuery,
                    onFilterChanged: cubit.changeFilter,
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: TaskListSection(
                      state: state,
                      tasks: tasks,
                      onRetry: cubit.loadTasks,
                      onClearSearch: () {
                        _searchController.clear();
                        cubit.changeQuery('');
                      },
                      onToggle: (task) => cubit.toggleTask(task.id),
                      onDelete: (task) {
                        showDeleteTaskDialog(
                          context,
                          task.id,
                          task.title,
                          onDelete: () => cubit.deleteTask(task.id),
                        );
                      },
                    ),
                  ),
                  TaskAddAction(
                    label: 'Add',
                    controller: _taskController,
                    onSave: cubit.addTask,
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

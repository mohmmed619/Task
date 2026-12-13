import 'package:app/controller/cubit/get_data/tasks_cubit.dart';
import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/dialogs/delete_task_dialog.dart';
import 'package:app/widgets/stat_card.dart';
import 'package:app/widgets/add_task_action.dart';
import 'package:app/widgets/app_logo.dart';
import 'package:app/widgets/task_filters.dart';
import 'package:app/widgets/task_controls.dart';
import 'package:app/widgets/task_list.dart';
import 'package:app/widgets/app_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DesktopHome extends StatefulWidget {
  const DesktopHome({super.key});

  @override
  State<DesktopHome> createState() => _DesktopHomeState();
}

class _DesktopHomeState extends State<DesktopHome> {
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
      body: BlocBuilder<TasksCubit, TasksState>(
        builder: (context, state) {
          final tasksCubit = context.read<TasksCubit>();
          final loadedTasks = state is TasksLoaded ? state : null;
          final tasks = loadedTasks?.filteredTasks ?? [];
          final totalCount = loadedTasks?.tasks.length ?? 0;
          final completedCount = loadedTasks?.completedCount ?? 0;
          final filter = loadedTasks?.filter ?? TaskFilter.all;

          return Row(
            children: [
              Container(
                width: 400,
                height: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    right: BorderSide(color: Colors.grey.shade200),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const AppLogo(size: 40),
                        const SizedBox(width: 12),
                        AppTitle(title: 'My Tasks', fontSize: 20),
                      ],
                    ),
                    const SizedBox(height: 36),
                    TaskControls(
                      completedCount: completedCount,
                      totalCount: totalCount,
                      selectedFilter: filter,
                      searchController: _searchController,
                      onSearchChanged: tasksCubit.changeQuery,
                      onFilterChanged: tasksCubit.changeFilter,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.grey.shade200),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Expanded(
                          child: TaskList(
                            state: state,
                            tasks: tasks,
                            onRetry: tasksCubit.loadTasks,
                            onClearSearch: () {
                              _searchController.clear();
                              tasksCubit.changeQuery('');
                              tasksCubit.changeFilter(TaskFilter.all);
                            },
                            onToggle: (task) => tasksCubit.toggleTask(task.id),
                            onDelete: (task) => showDeleteTaskDialog(
                              context,
                              task.id,
                              task.title,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 400,
                                vertical: 30,
                              ),
                              onDelete: () => tasksCubit.deleteTask(task.id),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              Container(
                color: AppColors.primary.withOpacity(0.10),
                child: SizedBox(
                  width: 320,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 32, 32, 32),
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTitle(title: 'My Tasks', fontSize: 30),
                          const SizedBox(height: 4),
                          Text(
                            'Plan your work and track your progress.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 20),
                          AddTaskAction(
                            label: 'Add Task',
                            controller: _newTaskController,
                            onSave: tasksCubit.addTask,
                          ),
                          const SizedBox(height: 24),
                          const Text(
                            'Overview',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          StatCard(
                            title: 'Total Tasks',
                            value: '$totalCount',
                            icon: Icons.list_alt,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 12),
                          StatCard(
                            title: 'Completed',
                            value: '$completedCount',
                            icon: Icons.check_circle_outline,
                            color: Colors.green,
                          ),
                          const SizedBox(height: 12),
                          StatCard(
                            title: 'Pending',
                            value: '${totalCount - completedCount}',
                            icon: Icons.access_time,
                            color: Colors.orange,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

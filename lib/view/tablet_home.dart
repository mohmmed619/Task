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

class TabletHome extends StatefulWidget {
  const TabletHome({super.key});

  @override
  State<TabletHome> createState() => _TabletHomeState();
}

class _TabletHomeState extends State<TabletHome> {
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
        child: BlocBuilder<TasksCubit, TasksState>(
          builder: (context, state) {
            final tasksCubit = context.read<TasksCubit>();
            final loadedTasks = state is TasksLoaded ? state : null;
            final tasks = loadedTasks?.filteredTasks ?? [];
            final totalCount = loadedTasks?.tasks.length ?? 0;
            final completedCount = loadedTasks?.completedCount ?? 0;
            final filter = loadedTasks?.filter ?? TaskFilter.all;

            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    children: [
                      const AppLogo(size: 48),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppTitle(title: 'My Tasks', fontSize: 26),
                            const SizedBox(height: 4),
                            Text(
                              'Plan your work and track your progress.',
                              style: TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: AddTaskAction(
                          label: 'Add Task',
                          controller: _newTaskController,
                          onSave: (title) => tasksCubit.addTask(title),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: StatCard(
                          title: 'Total Tasks',
                          value: '$totalCount',
                          icon: Icons.list_alt,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: StatCard(
                          title: 'Completed',
                          value: '$completedCount',
                          icon: Icons.check_circle_outline,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: StatCard(
                          title: 'Pending',
                          value: '${totalCount - completedCount}',
                          icon: Icons.access_time,
                          color: Colors.orange,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 300,
                          child: SingleChildScrollView(
                            child: Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(24),
                                border: Border.all(color: Colors.grey.shade200),
                              ),
                              child: TaskControls(
                                completedCount: completedCount,
                                totalCount: totalCount,
                                selectedFilter: filter,
                                searchController: _searchController,
                                onSearchChanged: tasksCubit.changeQuery,
                                onFilterChanged: tasksCubit.changeFilter,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: TaskList(
                              state: state,
                              tasks: tasks,
                              onRetry: tasksCubit.loadTasks,
                              onClearSearch: () {
                                _searchController.clear();
                                tasksCubit.changeQuery('');
                                tasksCubit.changeFilter(TaskFilter.all);
                              },
                              onToggle: (task) =>
                                  tasksCubit.toggleTask(task.id),
                              onDelete: (task) => showDeleteTaskDialog(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 100,
                                  vertical: 30,
                                ),
                                context,
                                task.id,
                                task.title,
                                onDelete: () => tasksCubit.deleteTask(task.id),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

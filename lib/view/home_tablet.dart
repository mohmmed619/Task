import 'package:app/controller/cubit/get_data/tasks_cubit.dart';
import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/dialogs/delete_task_dialog.dart';
import 'package:app/widgets/StatCard.dart';
import 'package:app/widgets/task_add_action.dart';
import 'package:app/widgets/task_app_logo.dart';
import 'package:app/widgets/task_filter_tabs.dart';
import 'package:app/widgets/task_controls_section.dart';
import 'package:app/widgets/task_list_section.dart';
import 'package:app/widgets/task_title_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Hometablet extends StatefulWidget {
  const Hometablet({super.key});

  @override
  State<Hometablet> createState() => _HometabletState();
}

class _HometabletState extends State<Hometablet> {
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
        child: BlocBuilder<TasksCubit, TasksState>(
          builder: (context, state) {
            final cubit = context.read<TasksCubit>();
            final loaded = state is TasksLoaded ? state : null;
            final tasks = loaded?.visible ?? [];
            final total = loaded?.tasks.length ?? 0;
            final done = loaded?.doneCount ?? 0;
            final filter = loaded?.filter ?? TaskFilter.all;

            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    children: [
                      const TaskAppLogo(size: 48),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TaskTitleLogo(Title: 'My Tasks', fontSize: 26),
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
                        child: TaskAddAction(
                          label: 'Add Task',
                          controller: _taskController,
                          onSave: (title) => cubit.addTask(title),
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
                          value: '$total',
                          icon: Icons.list_alt,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: StatCard(
                          title: 'Completed',
                          value: '$done',
                          icon: Icons.check_circle_outline,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: StatCard(
                          title: 'Pending',
                          value: '${total - done}',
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
                              child: TaskControlsSection(
                                done: done,
                                total: total,
                                selectedFilter: filter,
                                searchController: _searchController,
                                onSearchChanged: cubit.changeQuery,
                                onFilterChanged: cubit.changeFilter,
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
                            child: TaskListSection(
                              state: state,
                              tasks: tasks,
                              onRetry: cubit.loadTasks,
                              onClearSearch: () {
                                _searchController.clear();
                                cubit.changeQuery('');
                                cubit.changeFilter(TaskFilter.all);
                              },
                              onToggle: (task) => cubit.toggleTask(task.id),
                              onDelete: (task) => showDeleteTaskDialog(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 100,
                                  vertical: 30,
                                ),
                                context,
                                task.id,
                                task.title,
                                onDelete: () => cubit.deleteTask(task.id),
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

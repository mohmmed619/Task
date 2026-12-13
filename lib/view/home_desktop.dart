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

class HomeDesktop extends StatefulWidget {
  const HomeDesktop({super.key});

  @override
  State<HomeDesktop> createState() => _HomeDesktopState();
}

class _HomeDesktopState extends State<HomeDesktop> {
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
      body: BlocBuilder<TasksCubit, TasksState>(
        builder: (context, state) {
          final cubit = context.read<TasksCubit>();
          final loaded = state is TasksLoaded ? state : null;
          final tasks = loaded?.visible ?? [];
          final total = loaded?.tasks.length ?? 0;
          final done = loaded?.doneCount ?? 0;
          final filter = loaded?.filter ?? TaskFilter.all;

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
                        const TaskAppLogo(size: 40),
                        const SizedBox(width: 12),
                        TaskTitleLogo(Title: 'My Tasks', fontSize: 20),
                      ],
                    ),
                    const SizedBox(height: 36),
                    TaskControlsSection(
                      done: done,
                      total: total,
                      selectedFilter: filter,
                      searchController: _searchController,
                      onSearchChanged: cubit.changeQuery,
                      onFilterChanged: cubit.changeFilter,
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
                              context,
                              task.id,
                              task.title,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 400,
                                vertical: 30,
                              ),
                              onDelete: () => cubit.deleteTask(task.id),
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
                          TaskTitleLogo(Title: 'My Tasks', fontSize: 30),
                          const SizedBox(height: 4),
                          Text(
                            'Plan your work and track your progress.',
                            style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 20),
                          TaskAddAction(
                            label: 'Add Task',
                            controller: _taskController,
                            onSave: cubit.addTask,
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
                            value: '$total',
                            icon: Icons.list_alt,
                            color: AppColors.primary,
                          ),
                          const SizedBox(height: 12),
                          StatCard(
                            title: 'Completed',
                            value: '$done',
                            icon: Icons.check_circle_outline,
                            color: Colors.green,
                          ),
                          const SizedBox(height: 12),
                          StatCard(
                            title: 'Pending',
                            value: '${total - done}',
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

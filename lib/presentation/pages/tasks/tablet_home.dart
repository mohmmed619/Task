import 'package:app/logic/bloc/tasks/tasks_bloc.dart';
import 'package:app/logic/bloc/tasks/tasks_event.dart';
import 'package:app/logic/bloc/tasks/tasks_state.dart';
import 'package:app/presentation/dialogs/delete_task_dialog.dart';
import 'package:app/presentation/widgets/tasks/add_task_action.dart';
import 'package:app/presentation/widgets/common/app_logo.dart';
import 'package:app/presentation/widgets/tasks/task_filters.dart';
import 'package:app/presentation/widgets/tasks/task_controls.dart';
import 'package:app/presentation/widgets/tasks/task_list.dart';
import 'package:app/presentation/widgets/tasks/task_intro.dart';
import 'package:app/presentation/widgets/tasks/task_overview.dart';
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
      body: SafeArea(
        child: BlocBuilder<TasksBloc, TasksState>(
          builder: (context, state) {
            final tasksBloc = context.read<TasksBloc>();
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
                        child: const TaskIntro(
                          titleSize: 26,
                          descriptionSize: 13,
                        ),
                      ),
                      SizedBox(
                        width: 150,
                        child: AddTaskAction(
                          label: 'Add Task',
                          controller: _newTaskController,
                          onSave: (title) => tasksBloc.add(AddTask(title)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  TaskOverview(
                    totalCount: totalCount,
                    completedCount: completedCount,
                    horizontal: true,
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
                                onSearchChanged: (query) =>
                                    tasksBloc.add(ChangeQuery(query)),
                                onFilterChanged: (filter) =>
                                    tasksBloc.add(ChangeFilter(filter)),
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
                              onRetry: () => tasksBloc.add(const LoadTasks()),
                              onClearSearch: () {
                                _searchController.clear();
                                tasksBloc.add(const ChangeQuery(''));
                                tasksBloc.add(
                                  const ChangeFilter(TaskFilter.all),
                                );
                              },
                              onToggle: (task) =>
                                  tasksBloc.add(ToggleTask(task.id)),
                              onDelete: (task) => showDeleteTaskDialog(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 100,
                                  vertical: 30,
                                ),
                                context,
                                task.id,
                                task.title,
                                onDelete: () =>
                                    tasksBloc.add(DeleteTask(task.id)),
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

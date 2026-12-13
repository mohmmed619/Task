import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/model/task_model.dart';
import 'package:app/widgets/task_empty_state.dart';
import 'package:app/widgets/task_item.dart';
import 'package:flutter/material.dart';

class TaskListSection extends StatelessWidget {
  final TasksState state;
  final List<TaskModel> tasks;
  final VoidCallback onRetry;
  final VoidCallback onClearSearch;
  final ValueChanged<TaskModel> onToggle;
  final ValueChanged<TaskModel> onDelete;

  const TaskListSection({
    super.key,
    required this.state,
    required this.tasks,
    required this.onRetry,
    required this.onClearSearch,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final currentState = state;

    if (state is TasksLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (currentState is TasksFailure) {
      return Center(
        child: SingleChildScrollView(
          child: TaskEmptyState(
            color: AppColors.error,
            icon: Icons.error_outline_sharp,
            title: 'Couldn\'t load tasks',
            subtitle: currentState.message,
            buttonLabel: 'Retry',
            onPressed: onRetry,
          ),
        ),
      );
    }

    if (tasks.isEmpty) {
      return Center(
        child: SingleChildScrollView(
          child: TaskEmptyState(
            icon: Icons.search,
            title: 'No matching tasks',
            subtitle: 'Try another title or clear your search.',
            buttonLabel: 'Clear Search',
            onPressed: onClearSearch,
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskItem(
          isDone: task.isCompleted,
          title: task.title,
          onToggle: () => onToggle(task),
          onDelete: () => onDelete(task),
        );
      },
    );
  }
}

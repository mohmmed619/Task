import 'package:app/core/constants/con_img/con_img.dart';
import 'package:app/logic/bloc/tasks/tasks_state.dart';
import 'package:app/core/colors/app_colors.dart';
import 'package:app/data/models/task.dart';
import 'package:app/presentation/widgets/tasks/empty_state.dart';
import 'package:app/presentation/widgets/tasks/task_item.dart';
import 'package:flutter/material.dart';

class TaskList extends StatelessWidget {
  final TasksState state;
  final List<Task> tasks;
  final VoidCallback onRetry;
  final VoidCallback onClearSearch;
  final ValueChanged<Task> onToggle;
  final ValueChanged<Task> onDelete;

  const TaskList({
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
          child: EmptyState(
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
          child: EmptyState(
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
          imageUrl: imageForTask(task.title),
          isCompleted: task.isCompleted,
          title: task.title,
          onToggle: () => onToggle(task),
          onDelete: () => onDelete(task),
        );
      },
    );
  }
}

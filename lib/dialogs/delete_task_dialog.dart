import 'package:app/core/app_colors.dart';
import 'package:app/controller/cubit/get_data/tasks_cubit.dart';
import 'package:app/controller/cubit/get_data/tasks_state.dart';
import 'package:app/widgets/task_primary_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<bool?> showDeleteTaskDialog(
  BuildContext context,
  int taskId,
  String taskTitle, {
  required VoidCallback onDelete,
  EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 20),
}) {
  return showDialog<bool>(
    context: context,
    builder: (dialogContext) => BlocConsumer<TasksCubit, TasksState>(
      listener: (context, state) {
        if (state is TasksDeleteSuccess && state.taskId == taskId) {
          Navigator.of(dialogContext).pop(true);
        }
      },
      builder: (context, state) {
        final isLoading = state is TasksDeleting && state.taskId == taskId;
        final error = state is TasksDeleteFailure && state.taskId == taskId
            ? state.message
            : null;

        return PopScope(
          canPop: !isLoading,
          child: Padding(
            padding: padding,
            child: Dialog(
              backgroundColor: AppColors.surface,
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Delete task?',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '“$taskTitle” will be removed from your list.',
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    if (error != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        error,
                        style: const TextStyle(color: AppColors.error),
                      ),
                    ],
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: TaskPrimaryButton(
                            label: 'Cancel',
                            backgroundColor: AppColors.surface,
                            color: AppColors.textPrimary,
                            borderColor: AppColors.border,
                            onPressed: isLoading
                                ? null
                                : () => Navigator.pop(dialogContext, false),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TaskPrimaryButton(
                            isLoading: isLoading,
                            label: 'Delete',
                            backgroundColor: AppColors.error,
                            onPressed: isLoading ? null : onDelete,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}

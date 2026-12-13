import 'package:app/core/app_colors.dart';
import 'package:flutter/material.dart';

class TaskItem extends StatelessWidget {
  final bool isCompleted;
  final String title;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  const TaskItem({
    super.key,
    required this.onToggle,
    required this.onDelete,
    required this.title,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: isCompleted
            ? AppColors.primary.withValues(alpha: 0.08)
            : AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (child, animation) {
              return ScaleTransition(scale: animation, child: child);
            },
            child: Checkbox(
              key: ValueKey(isCompleted),
              value: isCompleted,
              activeColor: AppColors.primary,
              onChanged: (_) => onToggle(),
              shape: ContinuousRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(10),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                decoration: isCompleted ? TextDecoration.lineThrough : null,
                color: isCompleted ? AppColors.textSecondary : AppColors.textPrimary,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.delete_forever_outlined),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

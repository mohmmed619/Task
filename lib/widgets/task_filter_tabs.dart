import 'package:app/core/app_colors.dart';
import 'package:flutter/material.dart';

enum TaskFilter { all, pending, completed }

class TaskFilterTabs extends StatelessWidget {
  final TaskFilter selected;
  final ValueChanged<TaskFilter> onSelected;
  const TaskFilterTabs({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: TaskFilter.values.map((f) {
        final active = f == selected;
        return Expanded(
          child: GestureDetector(
            onTap: () => onSelected(f),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 14),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: active
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(
                f.name[0].toUpperCase() + f.name.substring(1),
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: active
                      ? AppColors.primary
                      : AppColors.textSecondary,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

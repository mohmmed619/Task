import 'package:app/presentation/widgets/tasks/task_filters.dart';
import 'package:app/presentation/widgets/tasks/progress_card.dart';
import 'package:app/presentation/widgets/tasks/task_search.dart';
import 'package:flutter/material.dart';

class TaskControls extends StatelessWidget {
  final int completedCount;
  final int totalCount;
  final TaskFilter selectedFilter;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<TaskFilter> onFilterChanged;

  const TaskControls({
    super.key,
    required this.completedCount,
    required this.totalCount,
    required this.selectedFilter,
    required this.searchController,
    required this.onSearchChanged,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProgressCard(
          completedCount: completedCount,
          totalCount: totalCount,
        ),
        const SizedBox(height: 16),
        TaskSearch(
          controller: searchController,
          onChanged: onSearchChanged,
        ),
        const SizedBox(height: 16),
        TaskFilters(selected: selectedFilter, onSelected: onFilterChanged),
      ],
    );
  }
}

import 'package:app/widgets/task_filter_tabs.dart';
import 'package:app/widgets/task_progress_card.dart';
import 'package:app/widgets/task_search_field.dart';
import 'package:flutter/material.dart';

class TaskControlsSection extends StatelessWidget {
  final int done;
  final int total;
  final TaskFilter selectedFilter;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<TaskFilter> onFilterChanged;

  const TaskControlsSection({
    super.key,
    required this.done,
    required this.total,
    required this.selectedFilter,
    required this.searchController,
    required this.onSearchChanged,
    required this.onFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TaskProgressCard(done: done, total: total),
        const SizedBox(height: 16),
        TaskSearchField(
          controller: searchController,
          onChanged: onSearchChanged,
        ),
        const SizedBox(height: 16),
        TaskFilterTabs(selected: selectedFilter, onSelected: onFilterChanged),
      ],
    );
  }
}

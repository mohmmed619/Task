import 'package:app/core/colors/app_colors.dart';
import 'package:app/presentation/widgets/tasks/stat_card.dart';
import 'package:flutter/material.dart';

class TaskOverview extends StatelessWidget {
  final int totalCount;
  final int completedCount;
  final bool horizontal;

  const TaskOverview({
    super.key,
    required this.totalCount,
    required this.completedCount,
    this.horizontal = false,
  });

  @override
  Widget build(BuildContext context) {
    final cards = [
      StatCard(
        title: 'Total Tasks',
        value: '$totalCount',
        icon: Icons.list_alt,
        color: AppColors.primary,
      ),
      StatCard(
        title: 'Completed',
        value: '$completedCount',
        icon: Icons.check_circle_outline,
        color: Colors.green,
      ),
      StatCard(
        title: 'Pending',
        value: '${totalCount - completedCount}',
        icon: Icons.access_time,
        color: Colors.orange,
      ),
    ];

    if (horizontal) {
      return Row(
        children: [
          for (var i = 0; i < cards.length; i++) ...[
            if (i > 0) const SizedBox(width: 14),
            Expanded(child: cards[i]),
          ],
        ],
      );
    }

    return Column(
      children: [
        for (var i = 0; i < cards.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          cards[i],
        ],
      ],
    );
  }
}

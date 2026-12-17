import 'package:app/core/colors/app_colors.dart';
import 'package:app/presentation/widgets/common/app_title.dart';
import 'package:flutter/material.dart';

class TaskIntro extends StatelessWidget {
  final double titleSize;
  final double descriptionSize;
  final CrossAxisAlignment alignment;

  const TaskIntro({
    super.key,
    required this.titleSize,
    required this.descriptionSize,
    this.alignment = CrossAxisAlignment.start,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignment,
      children: [
        AppTitle(title: 'My Tasks', fontSize: titleSize),
        const SizedBox(height: 4),
        Text(
          'Plan your work and track your progress.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: descriptionSize,
          ),
        ),
      ],
    );
  }
}

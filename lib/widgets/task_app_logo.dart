import 'package:app/core/app_colors.dart';
import 'package:flutter/material.dart';

class TaskAppLogo extends StatelessWidget {
  const TaskAppLogo({super.key, this.size = 56});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: Icon(
        Icons.check_box_outlined,
        color: AppColors.surface,
        size: size * 0.5,
      ),
    );
  }
}

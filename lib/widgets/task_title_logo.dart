import 'package:app/core/app_colors.dart';
import 'package:flutter/widgets.dart';

class TaskTitleLogo extends StatelessWidget {
  const TaskTitleLogo({super.key, this.fontSize, required this.Title});
  final double? fontSize;
  final String Title;
  @override
  Widget build(BuildContext context) {
    return Text(
      Title,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }
}

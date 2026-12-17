import 'package:app/core/colors/app_colors.dart';
import 'package:flutter/widgets.dart';

class AppTitle extends StatelessWidget {
  const AppTitle({super.key, this.fontSize, required this.title});
  final double? fontSize;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }
}

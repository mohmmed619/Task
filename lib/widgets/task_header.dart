import 'package:app/widgets/task_app_logo.dart';
import 'package:app/widgets/task_title_logo.dart';
import 'package:flutter/material.dart';

class TaskHeader extends StatelessWidget {
  final String title;
  final double titleSize;
  final double logoSize;

  const TaskHeader({
    super.key,
    this.title = 'My Tasks',
    this.titleSize = 25,
    this.logoSize = 40,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TaskTitleLogo(Title: title, fontSize: titleSize),
        TaskAppLogo(size: logoSize),
      ],
    );
  }
}

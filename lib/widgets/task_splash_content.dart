import 'package:app/widgets/task_app_logo.dart';
import 'package:app/widgets/task_title_logo.dart';
import 'package:flutter/material.dart';

class TaskSplashContent extends StatelessWidget {
  const TaskSplashContent();

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TaskAppLogo(size: 70),
        SizedBox(height: 16),
        TaskTitleLogo(Title: "Task Manager", fontSize: 20),
      ],
    );
  }
}

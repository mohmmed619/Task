import 'package:app/functions/show_task_sheet.dart';
import 'package:app/widgets/task_primary_button.dart';
import 'package:flutter/material.dart';

class TaskAddAction extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSave;
  final String label;

  const TaskAddAction({
    super.key,
    required this.controller,
    required this.onSave,
    this.label = 'Add task',
  });

  @override
  Widget build(BuildContext context) {
    return TaskPrimaryButton(
      label: label,
      icon: Icons.add,
      onPressed: () => showTaskSheet(
        context,
        controller: controller,
        onSave: onSave,
      ),
    );
  }
}

import 'package:app/presentation/dialogs/show_task_sheet.dart';
import 'package:app/presentation/widgets/common/primary_button.dart';
import 'package:flutter/material.dart';

class AddTaskAction extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSave;
  final String label;

  const AddTaskAction({
    super.key,
    required this.controller,
    required this.onSave,
    this.label = 'Add task',
  });

  @override
  Widget build(BuildContext context) {
    return PrimaryButton(
      label: label,
      icon: Icons.add,
      onPressed: () =>
          showTaskSheet(context, controller: controller, onSave: onSave),
    );
  }
}

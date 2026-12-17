import 'package:app/core/colors/app_colors.dart';
import 'package:app/presentation/widgets/auth/labeled_text_field.dart';
import 'package:app/presentation/widgets/common/primary_button.dart';
import 'package:app/presentation/widgets/common/app_title.dart';
import 'package:flutter/material.dart';

Future<void> showTaskSheet(
  BuildContext context, {
  required TextEditingController controller,
  required ValueChanged<String> onSave,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) => Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(sheetContext).viewInsets.bottom,
      ),
      child: _TaskSheet(controller: controller, onSave: onSave),
    ),
  );
}

class _TaskSheet extends StatefulWidget {
  final TextEditingController controller;
  final ValueChanged<String> onSave;
  const _TaskSheet({required this.controller, required this.onSave});

  @override
  State<_TaskSheet> createState() => _TaskSheetState();
}

class _TaskSheetState extends State<_TaskSheet> {
  bool get _canSave => widget.controller.text.trim().isNotEmpty;

  void _refresh() => setState(() {});

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_refresh);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_refresh);
    super.dispose();
  }

  void _save() {
    widget.onSave(widget.controller.text.trim());
    widget.controller.clear();
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Add Task',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AppTitle(title: 'Task title'),
          const SizedBox(height: 8),
          LabeledTextField(
            hint: 'e.g. Build task form',
            controller: widget.controller,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) {
              if (_canSave) _save();
            },
          ),
          const SizedBox(height: 12),
          PrimaryButton(
            label: 'Save',
            onPressed: _canSave ? _save : null,
            disabledForegroundColor: AppColors.error.withValues(alpha: 0.10),
          ),
        ],
      ),
    );
  }
}

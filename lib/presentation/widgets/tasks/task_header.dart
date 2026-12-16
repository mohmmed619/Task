import 'package:app/presentation/widgets/common/app_logo.dart';
import 'package:app/presentation/widgets/common/app_title.dart';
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
        AppTitle(title: title, fontSize: titleSize),
        AppLogo(size: logoSize),
      ],
    );
  }
}

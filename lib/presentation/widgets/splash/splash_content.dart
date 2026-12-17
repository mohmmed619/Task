import 'package:app/presentation/widgets/common/app_logo.dart';
import 'package:app/presentation/widgets/common/app_title.dart';
import 'package:flutter/material.dart';

class SplashContent extends StatelessWidget {
  const SplashContent({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppLogo(size: 70),
        SizedBox(height: 16),
        AppTitle(title: "Task Manager", fontSize: 20),
      ],
    );
  }
}

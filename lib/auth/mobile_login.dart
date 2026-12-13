import 'package:app/core/app_colors.dart';
import 'package:app/core/responsive/responsive_home.dart';
import 'package:app/widgets/task_login_form.dart';
import 'package:flutter/material.dart';

class MobileLogin extends StatelessWidget {
  const MobileLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 120),
          child: TaskLoginForm(homeBuilder: () => const ResponsiveHome()),
        ),
      ),
    );
  }
}

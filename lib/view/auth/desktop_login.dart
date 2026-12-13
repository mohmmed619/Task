import 'package:app/core/app_colors.dart';
import 'package:app/core/responsive/responsive_home.dart';
import 'package:app/widgets/task_login_form.dart';
import 'package:flutter/material.dart';

class DesktopLogin extends StatelessWidget {
  const DesktopLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Container(
                padding: const EdgeInsets.all(36),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFE0E0E8)),
                ),
                child: TaskLoginForm(
                  homeBuilder: () => const ResponsiveHome(),
                  logoSize: 56,
                  titleSize: 28,
                  subtitleSize: 14,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

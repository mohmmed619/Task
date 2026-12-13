import 'package:app/core/app_colors.dart';
import 'package:app/core/responsive/responsive_home.dart';
import 'package:app/widgets/task_login_form.dart';
import 'package:flutter/material.dart';

class TabletLogin extends StatelessWidget {
  const TabletLogin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 48,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.border.withValues(alpha: 0.2),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: TaskLoginForm(
                  homeBuilder: () => const ResponsiveHome(),
                  logoSize: 64,
                  titleSize: 30,
                  subtitleSize: 15,
                  logoGap: 20,
                  subtitleGap: 8,
                  afterSubtitleGap: 36,
                  fieldsGap: 20,
                  buttonGap: 32,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

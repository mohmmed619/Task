import 'package:app/core/colors/app_colors.dart';
import 'package:app/presentation/widgets/auth/login_form.dart';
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
          child: const LoginForm(),
        ),
      ),
    );
  }
}

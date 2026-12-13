import 'dart:async';
import 'package:app/view/auth/desktop_login.dart';
import 'package:app/view/auth/mobile_login.dart';
import 'package:app/view/auth/tablet_login.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/core/responsive/responsive_builder.dart';
import 'package:app/widgets/task_splash_content.dart';

import 'package:flutter/material.dart';

class TaskSplashPage extends StatefulWidget {
  const TaskSplashPage({super.key});

  @override
  State<TaskSplashPage> createState() => _TaskSplashPageState();
}

class _TaskSplashPageState extends State<TaskSplashPage> {
  double _opacity = 0;
  double _scale = 0.8;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        setState(() {
          _opacity = 1;
          _scale = 1;
        });
      }
    });

    _timer = Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const ResponsiveBuilder(
            mobile: MobileLogin(),
            tablet: TabletLogin(),
            desktop: DesktopLogin(),
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: const Duration(milliseconds: 800),
          child: AnimatedScale(
            scale: _scale,
            duration: const Duration(milliseconds: 800),
            curve: Curves.easeOutBack,
            child: const TaskSplashContent(),
          ),
        ),
      ),
    );
  }
}

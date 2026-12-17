import 'package:app/core/colors/app_colors.dart';
import 'package:app/core/constants/routing/app_providers.dart';
import 'package:app/presentation/widgets/tasks/internet_status.dart';
import 'package:app/core/constants/routing/app_router.dart';
import 'package:app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const TaskApp());
}

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: AppProviders.providers,
      child: MaterialApp(
        builder: (context, child) {
          return Stack(
            children: [
              child ?? const SizedBox.shrink(),
              const Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(child: InternetStatus()),
              ),
            ],
          );
        },
        theme: ThemeData(scaffoldBackgroundColor: AppColors.background),
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.splash,
        routes: AppRouter.routes,
      ),
    );
  }
}

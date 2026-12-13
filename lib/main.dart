import 'package:app/controller/cubit/get_data/tasks_cubit.dart';
import 'package:app/controller/cubit/login/login_cubit.dart';
import 'package:app/routes/app_routes.dart';
import 'package:app/routes_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LoginCubit()),
        BlocProvider(create: (_) => TasksCubit()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: AppRoutes.splash,
        routes: RoutesPage.routes,
      ),
    );
  }
}

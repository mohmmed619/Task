import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:app/logic/bloc/auth/login_bloc.dart';
import 'package:app/logic/bloc/connectivity/connectivity_bloc.dart';
import 'package:app/logic/bloc/security/security_bloc.dart';
import 'package:app/logic/bloc/tasks/tasks_bloc.dart';

class AppProviders {
  AppProviders._();

  static List<BlocProvider> get providers => [
    BlocProvider(create: (_) => LoginBloc()),
    BlocProvider(create: (_) => TasksBloc()),
    BlocProvider(create: (_) => SecurityBloc()),
    BlocProvider(create: (_) => ConnectivityBloc()),
  ];
}

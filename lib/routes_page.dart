import 'package:app/core/responsive/responsive_builder.dart';
import 'package:app/core/responsive/responsive_home.dart';
import 'package:app/routes/app_routes.dart';
import 'package:app/view/auth/desktop_login.dart';
import 'package:app/view/auth/mobile_login.dart';
import 'package:app/view/auth/tablet_login.dart';
import 'package:flutter/material.dart';
import 'package:app/widgets/task_splash_page.dart';

class RoutesPage {
  static Map<String, WidgetBuilder> routes = {
    AppRoutes.splash: (_) => const TaskSplashPage(),
    AppRoutes.login: (_) => const ResponsiveBuilder(
      mobile: MobileLogin(),
      tablet: TabletLogin(),
      desktop: DesktopLogin(),
    ),
    AppRoutes.home: (_) => const ResponsiveHome(),
  };
}

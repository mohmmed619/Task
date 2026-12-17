import 'package:app/presentation/responsive/responsive_builder.dart';
import 'package:app/presentation/responsive/responsive_home.dart';
import 'package:app/core/constants/routing/app_routes.dart';
import 'package:app/presentation/pages/auth/desktop_login.dart';
import 'package:app/presentation/pages/auth/mobile_login.dart';
import 'package:app/presentation/pages/auth/tablet_login.dart';
import 'package:flutter/material.dart';
import 'package:app/presentation/widgets/splash/splash_page.dart';

class AppRouter {
  static Map<String, WidgetBuilder> routes = {
    AppRoutes.splash: (_) => const SplashPage(),
    AppRoutes.login: (_) => const ResponsiveBuilder(
      mobile: MobileLogin(),
      tablet: TabletLogin(),
      desktop: DesktopLogin(),
    ),
    AppRoutes.home: (_) => const ResponsiveHome(),
  };
}

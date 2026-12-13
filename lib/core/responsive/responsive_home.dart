import 'package:app/core/responsive/responsive_builder.dart';
import 'package:app/view/home_desktop.dart';
import 'package:app/view/home_mobile.dart';
import 'package:app/view/home_tablet.dart';
import 'package:flutter/material.dart';

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveBuilder(
      mobile: HomeMobile(),
      tablet: Hometablet(),
      desktop: HomeDesktop(),
    );
  }
}

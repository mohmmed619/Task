import 'package:app/presentation/responsive/responsive_builder.dart';
import 'package:app/presentation/pages/tasks/desktop_home.dart';
import 'package:app/presentation/pages/tasks/mobile_home.dart';
import 'package:app/presentation/pages/tasks/tablet_home.dart';
import 'package:flutter/material.dart';

class ResponsiveHome extends StatelessWidget {
  const ResponsiveHome({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveBuilder(
      mobile: MobileHome(),
      tablet: TabletHome(),
      desktop: DesktopHome(),
    );
  }
}

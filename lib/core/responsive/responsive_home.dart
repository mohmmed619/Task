import 'package:app/core/responsive/responsive_builder.dart';
import 'package:app/view/desktop_home.dart';
import 'package:app/view/mobile_home.dart';
import 'package:app/view/tablet_home.dart';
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

import '../constants/constans_size_screen.dart';
import 'package:flutter/material.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < ConstansSizeScreen.mobile) return mobile;
        if (constraints.maxWidth < ConstansSizeScreen.tablet) {
          return tablet ?? mobile;
        }
        return desktop;
      },
    );
  }
}

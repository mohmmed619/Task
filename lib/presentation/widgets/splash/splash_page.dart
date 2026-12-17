import 'dart:async';

import 'package:app/logic/bloc/security/security_bloc.dart';
import 'package:app/logic/bloc/security/security_event.dart';
import 'package:app/logic/bloc/security/security_state.dart';
import 'package:app/routing/app_routes.dart';
import 'package:app/presentation/widgets/splash/splash_content.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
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
      if (mounted) {
        context.read<SecurityBloc>().add(const CheckDeviceSecurity());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SecurityBloc, SecurityState>(
      listener: (context, state) {
        if (state is SecurityAllowed) {
          Navigator.of(context).pushReplacementNamed(AppRoutes.login);
        } else if (state is SecurityBlocked) {
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            builder: (_) => AlertDialog(
              title: const Text('تحذير أمني'),
              content: Text(state.message),
            ),
          );
        } else if (state is SecurityFailure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: Center(
          child: AnimatedOpacity(
            opacity: _opacity,
            duration: const Duration(milliseconds: 800),
            child: AnimatedScale(
              scale: _scale,
              duration: const Duration(milliseconds: 800),
              curve: Curves.easeOutBack,
              child: const SplashContent(),
            ),
          ),
        ),
      ),
    );
  }
}

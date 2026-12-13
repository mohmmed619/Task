import 'package:app/controller/cubit/login/login_state.dart';
import 'package:app/core/app_colors.dart';
import 'package:app/validators/auth_login.dart';
import 'package:app/widgets/task_title_logo.dart';
import 'package:app/widgets/task_app_logo.dart';
import 'package:app/widgets/task_labeled_text_field.dart';
import 'package:app/widgets/task_primary_button.dart';
import 'package:app/controller/cubit/login/login_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TaskLoginForm extends StatefulWidget {
  final Widget Function() homeBuilder;
  final double logoSize;
  final double titleSize;
  final double subtitleSize;
  final double logoGap;
  final double subtitleGap;
  final double afterSubtitleGap;
  final double fieldsGap;
  final double buttonGap;

  const TaskLoginForm({
    super.key,
    required this.homeBuilder,
    this.logoSize = 50,
    this.titleSize = 25,
    this.subtitleSize = 13,
    this.logoGap = 16,
    this.subtitleGap = 6,
    this.afterSubtitleGap = 28,
    this.fieldsGap = 16,
    this.buttonGap = 24,
  });

  @override
  State<TaskLoginForm> createState() => _TaskLoginFormState();
}

class _TaskLoginFormState extends State<TaskLoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (context.read<LoginCubit>().state is LoginLoading) return;

    context.read<LoginCubit>().login(
      _emailController.text,
      _passwordController.text,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TaskAppLogo(size: widget.logoSize),
          SizedBox(height: widget.logoGap),
          TaskTitleLogo(Title: "Task Manager", fontSize: widget.titleSize),
          SizedBox(height: widget.subtitleGap),
          Text(
            'Enter your email and password to continue.',
            style: TextStyle(
              fontSize: widget.subtitleSize,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: widget.afterSubtitleGap),
          TaskTitleLogo(Title: 'Email'),
          TaskLabeledTextField(
            hint: 'name@example.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: AuthLogin.validateEmail,
          ),
          SizedBox(height: widget.fieldsGap),
          TaskTitleLogo(Title: 'password'),
          TaskLabeledTextField(
            hint: 'Enter your password',
            controller: _passwordController,
            isPassword: true,
            textInputAction: TextInputAction.done,
            validator: AuthLogin.validatePassword,
            onSubmitted: (_) => _submit(),
          ),
          SizedBox(height: widget.buttonGap),
          BlocConsumer<LoginCubit, LoginState>(
            listener: (context, state) {
              if (state is LoginSuccess) {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (_) => widget.homeBuilder()),
                );
              }

              if (state is LoginFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return TaskPrimaryButton(
                backgroundColor: AppColors.primary,
                label: 'Log In',
                isLoading: state is LoginLoading,
                onPressed: _submit,
              );
            },
          ),
        ],
      ),
    );
  }
}

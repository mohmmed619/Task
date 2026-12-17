import 'package:app/logic/bloc/auth/login_event.dart';
import 'package:app/logic/bloc/auth/login_state.dart';
import 'package:app/core/colors/app_colors.dart';
import 'package:app/core/validators/login_validator.dart';
import 'package:app/presentation/widgets/common/app_title.dart';
import 'package:app/presentation/widgets/common/app_logo.dart';
import 'package:app/presentation/widgets/auth/labeled_text_field.dart';
import 'package:app/presentation/widgets/common/primary_button.dart';
import 'package:app/logic/bloc/auth/login_bloc.dart';
import 'package:app/routing/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  final double logoSize;
  final double titleSize;
  final double subtitleSize;
  final double logoGap;
  final double subtitleGap;
  final double afterSubtitleGap;
  final double fieldsGap;
  final double buttonGap;

  const LoginForm({
    super.key,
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
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final loginBloc = context.read<LoginBloc>();
    if (loginBloc.state is LoginLoading) return;

    loginBloc.add(
      LoginSubmitted(_emailController.text, _passwordController.text),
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
          AppLogo(size: widget.logoSize),
          SizedBox(height: widget.logoGap),
          AppTitle(title: "Task Manager", fontSize: widget.titleSize),
          SizedBox(height: widget.subtitleGap),
          Text(
            'Enter your email and password to continue.',
            style: TextStyle(
              fontSize: widget.subtitleSize,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: widget.afterSubtitleGap),
          AppTitle(title: 'Email'),
          LabeledTextField(
            hint: 'name@example.com',
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            validator: LoginValidator.validateEmail,
          ),
          SizedBox(height: widget.fieldsGap),
          AppTitle(title: 'password'),
          LabeledTextField(
            hint: 'Enter your password',
            controller: _passwordController,
            isPassword: true,
            textInputAction: TextInputAction.done,
            validator: LoginValidator.validatePassword,
            onSubmitted: (_) => _submit(),
          ),
          SizedBox(height: widget.buttonGap),
          BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state is LoginSuccess) {
                Navigator.of(context).pushReplacementNamed(AppRoutes.home);
              }

              if (state is LoginFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return PrimaryButton(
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

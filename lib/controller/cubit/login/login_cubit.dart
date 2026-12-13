import 'package:app/controller/cubit/login/login_state.dart';
import 'package:app/validators/login_validator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitial());

  Future<void> login(String email, String password) async {
    final emailError = LoginValidator.validateEmail(email);
    final passwordError = LoginValidator.validatePassword(password);

    if (emailError != null || passwordError != null) {
      emit(LoginFailure(emailError ?? passwordError!));
      return;
    }

    emit(LoginLoading());

    await Future.delayed(const Duration(seconds: 1));

    emit(LoginSuccess());
  }
}

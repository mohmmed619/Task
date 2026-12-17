import 'package:app/core/validators/login_validator.dart';
import 'package:app/logic/bloc/auth/login_event.dart';
import 'package:app/logic/bloc/auth/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginSubmitted>(_submitLogin);
  }

  Future<void> _submitLogin(
    LoginSubmitted event,
    Emitter<LoginState> emit,
  ) async {
    final emailError = LoginValidator.validateEmail(event.email);
    final passwordError = LoginValidator.validatePassword(event.password);

    if (emailError != null || passwordError != null) {
      emit(LoginFailure(emailError ?? passwordError!));
      return;
    }

    emit(LoginLoading());
    await Future.delayed(const Duration(seconds: 1));
    emit(LoginSuccess());
  }
}

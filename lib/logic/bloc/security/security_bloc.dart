import 'package:app/core/network/security/security_service.dart';
import 'package:app/logic/bloc/security/security_event.dart';
import 'package:app/logic/bloc/security/security_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SecurityBloc extends Bloc<SecurityEvent, SecurityState> {
  SecurityBloc({SecurityService? service})
    : _service = service ?? SecurityService(),
      super(SecurityInitial()) {
    on<CheckDeviceSecurity>(_checkDeviceSecurity);
  }

  final SecurityService _service;

  Future<void> _checkDeviceSecurity(
    CheckDeviceSecurity event,
    Emitter<SecurityState> emit,
  ) async {
    emit(SecurityLoading());

    try {
      if (await _service.isDeviceRooted()) {
        emit(SecurityBlocked('لا يمكن متابعة التشغيل على جهاز مروّت.'));
        return;
      }

      if (await _service.isVpnActive()) {
        emit(SecurityBlocked('أوقف اتصال VPN قبل متابعة استخدام التطبيق.'));
        return;
      }

      emit(SecurityAllowed());
    } catch (_) {
      emit(SecurityFailure('تعذر التحقق من أمان الجهاز'));
    }
  }
}

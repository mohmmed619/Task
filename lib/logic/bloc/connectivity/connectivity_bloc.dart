import 'dart:async';

import 'package:app/core/network/connectivity/connectivity_plus.dart';
import 'package:app/logic/bloc/connectivity/connectivity_event.dart';
import 'package:app/logic/bloc/connectivity/connectivity_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ConnectivityBloc extends Bloc<ConnectivityEvent, ConnectivityState> {
  ConnectivityBloc({ConnectivityService? service})
    : _service = service ?? ConnectivityService(),
      super(const ConnectivityLoading()) {
    on<StartMonitoring>(_start);
    on<ConnectivityChanged>(_changed);
    add(StartMonitoring());
  }

  final ConnectivityService _service;
  StreamSubscription<bool>? _sub;
  bool? _last;

  Future<void> _start(
    StartMonitoring event,
    Emitter<ConnectivityState> emit,
  ) async {
    _sub = _service.connectionStream.listen(
      (connected) => add(ConnectivityChanged(connected)),
      onError: (_) {},
    );
    add(ConnectivityChanged(await _service.hasConnection()));
  }

  Future<void> _changed(
    ConnectivityChanged event,
    Emitter<ConnectivityState> emit,
  ) async {
    final wasOffline = _last == false;
    _last = event.isConnected;

    if (!event.isConnected) {
      emit(const InternetDisconnected());
    } else if (!wasOffline) {
      emit(const InternetConnected());
    } else {
      emit(const InternetRestored());
      await Future.delayed(const Duration(seconds: 3));
      if (_last == true && !isClosed) emit(const InternetConnected());
    }
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}

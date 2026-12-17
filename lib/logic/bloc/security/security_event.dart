import 'package:equatable/equatable.dart';

abstract class SecurityEvent extends Equatable {
  const SecurityEvent();
}

class CheckDeviceSecurity extends SecurityEvent {
  const CheckDeviceSecurity();

  @override
  List<Object?> get props => [];
}

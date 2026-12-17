import 'package:equatable/equatable.dart';

abstract class SecurityState extends Equatable {}

class SecurityInitial extends SecurityState {
  @override
  List<Object?> get props => [];
}

class SecurityLoading extends SecurityState {
  @override
  List<Object?> get props => [];
}

class SecurityAllowed extends SecurityState {
  @override
  List<Object?> get props => [];
}

class SecurityBlocked extends SecurityState {
  final String message;

  SecurityBlocked(this.message);

  @override
  List<Object?> get props => [message];
}

class SecurityFailure extends SecurityState {
  final String message;

  SecurityFailure(this.message);

  @override
  List<Object?> get props => [message];
}

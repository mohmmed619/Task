import 'package:equatable/equatable.dart';

abstract class ConnectivityState extends Equatable {
  const ConnectivityState();

  @override
  List<Object?> get props => [];
}

class ConnectivityLoading extends ConnectivityState {
  const ConnectivityLoading();
}

class InternetConnected extends ConnectivityState {
  const InternetConnected();
}

class InternetDisconnected extends ConnectivityState {
  const InternetDisconnected();
}

class InternetRestored extends ConnectivityState {
  const InternetRestored();
}

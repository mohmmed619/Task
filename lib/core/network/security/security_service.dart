import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:root_jailbreak_guard/root_jailbreak_guard.dart';

class SecurityService {
  final Connectivity _connectivity = Connectivity();

  Future<bool> isDeviceRooted() => RootJailbreakGuard.jailbroken;

  Future<bool> isVpnActive() async {
    final results = await _connectivity.checkConnectivity();
    return results.contains(ConnectivityResult.vpn);
  }
}

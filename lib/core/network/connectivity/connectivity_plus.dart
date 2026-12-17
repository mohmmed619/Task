import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:http/http.dart' as http;

class ConnectivityService {
  ConnectivityService({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;
  static final Uri _internetCheckUri = Uri.https(
    'www.google.com',
    '/generate_204',
  );

  Future<bool> hasConnection() async {
    final results = await _connectivity.checkConnectivity();
    return _hasInternetAccess(results);
  }

  Stream<bool> get connectionStream {
    return _connectivity.onConnectivityChanged
        .asyncMap(_hasInternetAccess)
        .distinct();
  }

  Future<bool> _hasInternetAccess(List<ConnectivityResult> results) async {
    if (!results.any((result) => result != ConnectivityResult.none)) {
      return false;
    }

    try {
      final response = await http
          .get(_internetCheckUri)
          .timeout(const Duration(seconds: 4));
      return response.statusCode == 204;
    } on TimeoutException {
      return false;
    } on http.ClientException {
      return false;
    }
  }
}

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'network_checker.g.dart';

abstract interface class NetworkChecker {
  Future<bool> get hasConnection;
}

class ConnectivityNetworkChecker implements NetworkChecker {
  ConnectivityNetworkChecker({Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  @override
  Future<bool> get hasConnection async {
    final results = await _connectivity.checkConnectivity();
    if (results.isEmpty) return false;
    return results.any((result) => result != ConnectivityResult.none);
  }
}

@Riverpod(keepAlive: true)
NetworkChecker networkChecker(Ref ref) {
  return ConnectivityNetworkChecker();
}

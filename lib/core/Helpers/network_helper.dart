import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';

/// Helper class to check network connectivity status
class NetworkHelper {
  static final Connectivity _connectivity = Connectivity();

  /// Check if device has internet connection
  /// Returns true if connected to WiFi or Mobile Data
  static Future<bool> isConnected() async {
    try {
      final List<ConnectivityResult> connectivityResult = await _connectivity
          .checkConnectivity();

      // Check if connected to WiFi or Mobile Data
      return connectivityResult.contains(ConnectivityResult.wifi) ||
          connectivityResult.contains(ConnectivityResult.mobile);
    } catch (e) {
      debugPrint('❌ Error checking connectivity: $e');
      return false;
    }
  }

  /// Get the current connectivity status
  /// Returns: wifi, mobile, ethernet, bluetooth, none, vpn, or other
  static Future<List<ConnectivityResult>> getConnectivityStatus() async {
    try {
      return await _connectivity.checkConnectivity();
    } catch (e) {
      debugPrint('❌ Error getting connectivity status: $e');
      return [ConnectivityResult.none];
    }
  }

  /// Get connectivity status as a readable string
  static Future<String> getConnectivityStatusString() async {
    final status = await getConnectivityStatus();

    if (status.contains(ConnectivityResult.wifi)) {
      return 'WiFi';
    } else if (status.contains(ConnectivityResult.mobile)) {
      return 'Mobile Data';
    } else if (status.contains(ConnectivityResult.ethernet)) {
      return 'Ethernet';
    } else if (status.contains(ConnectivityResult.vpn)) {
      return 'VPN';
    } else if (status.contains(ConnectivityResult.bluetooth)) {
      return 'Bluetooth';
    } else if (status.contains(ConnectivityResult.none)) {
      return 'No Connection';
    } else {
      return 'Other';
    }
  }

  /// Listen to connectivity changes
  /// Returns a stream that emits connectivity status changes
  static Stream<List<ConnectivityResult>> onConnectivityChanged() {
    return _connectivity.onConnectivityChanged;
  }

  /// Show a dialog if no internet connection
  static Future<bool> checkAndShowNoInternetDialog(BuildContext context) async {
    final isConnected = await NetworkHelper.isConnected();

    if (!isConnected) {
      if (context.mounted) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => AlertDialog(
            title: const Row(
              children: [
                Icon(Icons.wifi_off, color: Colors.red),
                SizedBox(width: 8),
                Text('No Internet Connection'),
              ],
            ),
            content: const Text(
              'Please check your WiFi or Mobile Data connection and try again.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
      return false; // No internet
    }

    return true; // Has internet
  }

  /// Show a snackbar if no internet connection
  static Future<bool> checkAndShowNoInternetSnackbar(
    BuildContext context,
  ) async {
    final isConnected = await NetworkHelper.isConnected();

    if (!isConnected) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Row(
              children: [
                Icon(Icons.wifi_off, color: Colors.white),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'No internet connection. Please check your WiFi or Mobile Data.',
                  ),
                ),
              ],
            ),
            backgroundColor: Colors.red,
            duration: Duration(seconds: 3),
          ),
        );
      }
      return false; // No internet
    }

    return true; // Has internet
  }
}

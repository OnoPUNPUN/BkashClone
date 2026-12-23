import 'dart:async';
import 'dart:io';

class InternetChecker {
  const InternetChecker({
    this.lookupHost = 'google.com',
    this.timeout = const Duration(seconds: 3),
  });

  final String lookupHost;
  final Duration timeout;

  Future<bool> hasInternet() async {
    try {
      final result = await InternetAddress.lookup(lookupHost).timeout(timeout);
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }
}

import 'package:flutter/services.dart';

/// Dart side of the security method channel implemented in MainActivity.
///
/// Best-effort: on platforms without the channel (tests, non-Android) it
/// degrades to null rather than throwing, so cooldown checks never fail on
/// the channel's account.
abstract final class PlatformSecurity {
  static const _channel = MethodChannel(
    'com.openbitcointracker.app/platform_security',
  );

  /// Monotonic milliseconds since boot, or null where unavailable.
  static Future<int?> elapsedRealtimeMs() async {
    try {
      return await _channel.invokeMethod<int>('elapsedRealtime');
    } on MissingPluginException {
      return null;
    } on PlatformException {
      return null;
    }
  }
}

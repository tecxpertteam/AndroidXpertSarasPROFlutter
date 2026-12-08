import 'package:flutter/services.dart';

/// Opens Android system Bluetooth settings (native Reset path).
class BluetoothSettingsLauncher {
  BluetoothSettingsLauncher({MethodChannel? channel})
    : _channel =
          channel ?? const MethodChannel('com.tecxpert.saras_pro/bluetooth');

  final MethodChannel _channel;

  Future<void> openBluetoothSettings() async {
    await _channel.invokeMethod<void>('openBluetoothSettings');
  }
}

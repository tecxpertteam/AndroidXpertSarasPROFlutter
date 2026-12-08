import 'package:flutter/services.dart';

/// Method + event bridge to Android classic RFCOMM SPP.
class ClassicSppPlatform {
  ClassicSppPlatform({MethodChannel? methodChannel, EventChannel? eventChannel})
    : _method =
          methodChannel ??
          const MethodChannel('com.tecxpert.saras_pro/bluetooth_spp'),
      _events =
          eventChannel ??
          const EventChannel('com.tecxpert.saras_pro/bluetooth_spp_lines');

  final MethodChannel _method;
  final EventChannel _events;

  Stream<Map<Object?, Object?>> get events => _events
      .receiveBroadcastStream()
      .map((e) => Map<Object?, Object?>.from(e as Map));

  Future<void> connectWeight({
    required String address,
    required bool applyConfig,
    required Map<String, String> config,
  }) async {
    await _method.invokeMethod<void>('connectWeight', {
      'address': address,
      'applyConfig': applyConfig,
      'config': config,
    });
  }

  Future<void> disconnectWeight() async {
    await _method.invokeMethod<void>('disconnectWeight');
  }

  Future<void> tareWeight() async {
    await _method.invokeMethod<void>('tareWeight');
  }

  Future<void> connectPrinter(String address) async {
    await _method.invokeMethod<void>('connectPrinter', {'address': address});
  }

  Future<void> disconnectPrinter() async {
    await _method.invokeMethod<void>('disconnectPrinter');
  }

  Future<void> printSlip({
    required String mpName,
    required String mpCode,
    required String weight,
    required String fat,
    required String snf,
    required String rate,
    required String amount,
  }) async {
    await _method.invokeMethod<void>('printSlip', {
      'mpName': mpName,
      'mpCode': mpCode,
      'weight': weight,
      'fat': fat,
      'snf': snf,
      'rate': rate,
      'amount': amount,
    });
  }
}

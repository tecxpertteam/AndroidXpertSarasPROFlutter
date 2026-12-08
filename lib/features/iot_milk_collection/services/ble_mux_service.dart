import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

import 'mux_line_parser.dart';

/// Nordic UART GATT session matching `ActivityMilkCollectionDashboardBle`.
class BleMuxService {
  static final Guid serviceUuid = Guid('6e400001-b5a3-f393-e0a9-e50e24dcca9e');
  static final Guid txUuid = Guid('6e400002-b5a3-f393-e0a9-e50e24dcca9e');
  static final Guid rxUuid = Guid('6e400003-b5a3-f393-e0a9-e50e24dcca9e');

  MuxLineParser _parser = MuxLineParser();
  BluetoothDevice? _device;
  BluetoothCharacteristic? _tx;
  StreamSubscription<List<int>>? _notifySub;
  StreamSubscription<BluetoothConnectionState>? _connSub;

  final _readingsController = StreamController<MuxReadings>.broadcast();
  final _statusController = StreamController<String>.broadcast();

  Stream<MuxReadings> get readings => _readingsController.stream;
  Stream<String> get status => _statusController.stream;
  bool get isConnected => _device?.isConnected == true;
  MuxReadings get currentReadings => _parser.current;

  Future<void> connect({
    required String mac,
    String weightBrand = 'EVEREST DIGI SCALE',
    String analyzerBrand = 'LACTOSCAN',
  }) async {
    await disconnect();
    _parser = MuxLineParser(
      weightBrand: weightBrand,
      analyzerBrand: analyzerBrand,
    );

    if (kIsWeb) {
      throw StateError('BLE mux is Android-only');
    }

    final device = BluetoothDevice.fromId(mac);
    _device = device;
    _emitStatus('Connecting…');

    _connSub = device.connectionState.listen((state) {
      if (state == BluetoothConnectionState.disconnected) {
        _emitStatus('Disconnected');
      }
    });

    await device.connect(
      license: License.commercial,
      timeout: const Duration(seconds: 35),
      mtu: 247,
    );

    final services = await device.discoverServices();
    BluetoothService? uart;
    for (final s in services) {
      if (s.uuid == serviceUuid) {
        uart = s;
        break;
      }
    }
    if (uart == null) {
      throw StateError('Nordic UART service not found on device');
    }

    BluetoothCharacteristic? tx;
    BluetoothCharacteristic? rx;
    for (final c in uart.characteristics) {
      if (c.uuid == txUuid) tx = c;
      if (c.uuid == rxUuid) rx = c;
    }
    if (tx == null || rx == null) {
      throw StateError('Nordic UART TX/RX characteristics missing');
    }
    _tx = tx;

    await rx.setNotifyValue(true);
    _notifySub = rx.onValueReceived.listen((bytes) {
      final chunk = utf8.decode(bytes, allowMalformed: true);
      final readings = _parser.ingestChunk(chunk);
      if (readings != null) {
        _readingsController.add(readings);
      }
    });

    _emitStatus('Connected — starting MUX session');
    await _startMuxSession();
    _emitStatus('MUX ready');
  }

  Future<void> _startMuxSession() async {
    await _sendCommand('+++');
    await Future<void>.delayed(const Duration(seconds: 1));
    await _sendCommand('ATP+Password12');
    await Future<void>.delayed(const Duration(seconds: 1));
    await _sendCommand('ATB2+3');
    await Future<void>.delayed(const Duration(seconds: 1));
    await _sendCommand('DATA');
    await Future<void>.delayed(const Duration(milliseconds: 500));
  }

  Future<void> _sendCommand(String cmd) async {
    final tx = _tx;
    if (tx == null) return;
    await tx.write(utf8.encode('$cmd\r\n'), withoutResponse: false);
  }

  Future<void> sendTare() async {
    final tx = _tx;
    if (tx == null) throw StateError('Not connected');
    await tx.write(utf8.encode('[U1]T\r\n'), withoutResponse: false);
  }

  void clearReadings() {
    _parser.clearReadings();
    _readingsController.add(_parser.current);
  }

  Future<void> disconnect() async {
    await _notifySub?.cancel();
    _notifySub = null;
    await _connSub?.cancel();
    _connSub = null;
    _tx = null;
    final device = _device;
    _device = null;
    if (device != null) {
      try {
        await device.disconnect();
      } catch (_) {}
    }
  }

  Future<void> dispose() async {
    await disconnect();
    await _readingsController.close();
    await _statusController.close();
  }

  void _emitStatus(String value) {
    if (!_statusController.isClosed) {
      _statusController.add(value);
    }
  }
}

import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/ble_device_store.dart';
import '../../platform/bluetooth_settings_launcher.dart';

/// Args for native `ActivityConnectionScreen` (`screen` extra `"1"` = Terminal).
class BleConnectionArgs {
  const BleConnectionArgs({this.fromTerminalSettings = false});

  /// When true, Next finishes back to caller (native `screen=1`).
  final bool fromTerminalSettings;
}

class _FoundDevice {
  const _FoundDevice({
    required this.mac,
    required this.name,
    required this.isBle,
  });

  final String mac;
  final String name;
  final bool isBle;
}

/// Flutter parity for native `ActivityConnectionScreen` (scan / save MACs).
class BleConnectionScreen extends ConsumerStatefulWidget {
  const BleConnectionScreen({super.key, this.args = const BleConnectionArgs()});

  final BleConnectionArgs args;

  @override
  ConsumerState<BleConnectionScreen> createState() =>
      _BleConnectionScreenState();
}

class _BleConnectionScreenState extends ConsumerState<BleConnectionScreen> {
  BleDeviceStore? _store;
  BleDeviceAssignment _assignment = BleDeviceAssignment.empty;
  bool _hydrated = false;
  bool _scanning = false;
  String? _status;
  StreamSubscription<List<ScanResult>>? _scanSub;
  final Map<String, _FoundDevice> _found = {};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hydrated) return;
    _store = BleDeviceStore(ref.read(prefsServiceProvider));
    _assignment = _store!.load();
    _hydrated = true;
    unawaited(_ensurePermissions());
  }

  @override
  void dispose() {
    unawaited(_stopScan());
    super.dispose();
  }

  Future<bool> _ensurePermissions() async {
    if (kIsWeb || !Platform.isAndroid) {
      if (mounted) {
        context.showSnackBar(
          AppLocalizations.of(context).bleAndroidOnly,
          isError: true,
        );
      }
      return false;
    }

    final perms = <Permission>[
      Permission.bluetoothScan,
      Permission.bluetoothConnect,
      Permission.locationWhenInUse,
    ];
    final statuses = await perms.request();
    final ok = statuses.values.every((s) => s.isGranted || s.isLimited);
    if (!ok && mounted) {
      context.showSnackBar(
        AppLocalizations.of(context).bluetoothPermissionsRequired,
        isError: true,
      );
    }
    return ok;
  }

  Future<void> _reload() async {
    final store = _store;
    if (store == null) return;
    setState(() => _assignment = store.load());
  }

  Future<void> _openSheet(BleDeviceSlot slot) async {
    final l10n = AppLocalizations.of(context);
    if (!await FlutterBluePlus.isSupported) {
      if (!mounted) return;
      context.showSnackBar(l10n.bluetoothNotSupported, isError: true);
      return;
    }
    if (!await _ensurePermissions()) return;

    final adapter = await FlutterBluePlus.adapterState.first;
    if (adapter != BluetoothAdapterState.on) {
      try {
        await FlutterBluePlus.turnOn();
      } catch (_) {
        if (!mounted) return;
        context.showSnackBar(l10n.enableBluetooth, isError: true);
        return;
      }
    }

    _found.clear();
    await _preloadBonded();
    if (!mounted) return;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setSheetState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      slot == BleDeviceSlot.weight
                          ? l10n.selectIotMux
                          : l10n.selectPrinter,
                      style: Theme.of(ctx).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _status ??
                          (_scanning
                              ? l10n.scanningDevices
                              : l10n.scanFinished),
                      style: Theme.of(ctx).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(
                        maxHeight: MediaQuery.sizeOf(ctx).height * 0.45,
                      ),
                      child: _found.isEmpty
                          ? Padding(
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              child: Center(child: Text(l10n.noDevicesFound)),
                            )
                          : ListView.separated(
                              shrinkWrap: true,
                              itemCount: _found.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 8),
                              itemBuilder: (_, i) {
                                final d = _found.values.elementAt(i);
                                return DbtRecordCard(
                                  icon: Icons.bluetooth_rounded,
                                  color: const Color(0xFF1E88E5),
                                  onTap: () async {
                                    Navigator.of(ctx).pop();
                                    await _selectDevice(slot, d);
                                  },
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      DbtRecordTitle(
                                        d.name.isEmpty ? d.mac : d.name,
                                      ),
                                      const SizedBox(height: 4),
                                      DbtRecordDetail(
                                        icon: Icons.tag_outlined,
                                        text:
                                            '${d.mac}${d.isBle ? ' · BLE' : ''}',
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                    ),
                    const SizedBox(height: 12),
                    DbtPrimaryButton(
                      label: l10n.scanDevices,
                      icon: Icons.bluetooth_searching,
                      onPressed: _scanning
                          ? null
                          : () async {
                              await _startScan(
                                onUpdate: () => setSheetState(() {}),
                              );
                              setSheetState(() {});
                            },
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    ).whenComplete(_stopScan);
  }

  Future<void> _preloadBonded() async {
    try {
      final bonded = await FlutterBluePlus.bondedDevices;
      for (final d in bonded) {
        final mac = d.remoteId.str;
        if (mac.isEmpty) continue;
        final name = d.platformName.isNotEmpty
            ? d.platformName
            : (d.advName.isNotEmpty ? d.advName : mac);
        _found[mac] = _FoundDevice(mac: mac, name: name, isBle: false);
      }
    } catch (_) {
      // Permissions / adapter race — ignore; scan may still work.
    }
    if (mounted) setState(() {});
  }

  Future<void> _startScan({VoidCallback? onUpdate}) async {
    final l10n = AppLocalizations.of(context);
    await _stopScan();
    setState(() {
      _scanning = true;
      _status = l10n.scanningDevices;
    });
    onUpdate?.call();

    _scanSub = FlutterBluePlus.onScanResults.listen(
      (results) {
        for (final r in results) {
          final mac = r.device.remoteId.str;
          if (mac.isEmpty) continue;
          final name = r.advertisementData.advName.isNotEmpty
              ? r.advertisementData.advName
              : (r.device.platformName.isNotEmpty
                    ? r.device.platformName
                    : mac);
          _found[mac] = _FoundDevice(mac: mac, name: name, isBle: true);
        }
        if (mounted) setState(() {});
        onUpdate?.call();
      },
      onError: (Object e) {
        if (mounted) {
          setState(() => _status = e.toString());
        }
        onUpdate?.call();
      },
    );
    FlutterBluePlus.cancelWhenScanComplete(_scanSub!);

    try {
      await FlutterBluePlus.startScan(timeout: const Duration(seconds: 10));
    } catch (e) {
      if (mounted) {
        setState(() {
          _scanning = false;
          _status = e.toString();
        });
      }
      onUpdate?.call();
      return;
    }

    if (mounted) {
      setState(() {
        _scanning = false;
        _status = l10n.scanFinished;
      });
    }
    onUpdate?.call();
  }

  Future<void> _stopScan() async {
    await _scanSub?.cancel();
    _scanSub = null;
    try {
      await FlutterBluePlus.stopScan();
    } catch (_) {}
    if (mounted) setState(() => _scanning = false);
  }

  Future<void> _selectDevice(BleDeviceSlot slot, _FoundDevice device) async {
    final store = _store;
    if (store == null) return;
    await store.saveDevice(
      slot: slot,
      mac: device.mac,
      name: device.name,
      deviceType: device.isBle ? 'ble' : 'classic',
    );
    await _reload();
  }

  Future<void> _onNext() async {
    final l10n = AppLocalizations.of(context);
    final store = _store;
    if (store == null) return;
    final current = store.load();
    if (!current.hasWeight) {
      context.showSnackBar(l10n.pleaseConnectIotMux, isError: true);
      return;
    }

    final type = current.deviceType.isNotEmpty ? current.deviceType : 'ble';
    await store.confirmDeviceType(type);

    if (!mounted) return;
    if (widget.args.fromTerminalSettings) {
      Navigator.of(context).maybePop();
      return;
    }

    context.pushReplacementNamed(RouteNames.iotMilkCollection);
  }

  Future<void> _onReset() async {
    final l10n = AppLocalizations.of(context);
    final store = _store;
    if (store == null) return;
    await store.reset();
    await _reload();
    if (!mounted) return;
    context.showSnackBar(l10n.bleMemoryCleared);
    try {
      await BluetoothSettingsLauncher().openBluetoothSettings();
    } catch (_) {
      // Non-fatal; user can open Settings manually.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final weightOk = _assignment.hasWeight;
    final printerOk = _assignment.hasPrinter;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(title: l10n.deviceConnection),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 20),
                  children: [
                    Stack(
                      children: [
                        const Positioned(
                          top: 0,
                          left: 0,
                          right: 0,
                          child: DbtHeaderWave(),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                          child: DbtCentered(
                            child: DbtCard(
                              child: Text(
                                l10n.deviceConnectionHint,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.onSurfaceVariant,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      child: DbtCentered(
                        child: _DeviceCard(
                          title: l10n.iotMux,
                          macLabel: weightOk
                              ? '${l10n.mac}: ${_assignment.weightMac}'
                              : l10n.notConnected,
                          nameLabel: weightOk
                              ? '${l10n.name}: ${_assignment.weightName}'
                              : '${l10n.name}: N/A',
                          connected: weightOk,
                          onTap: () => _openSheet(BleDeviceSlot.weight),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: DbtCentered(
                        child: _DeviceCard(
                          title: l10n.printer,
                          macLabel: printerOk
                              ? '${l10n.mac}: ${_assignment.printerMac}'
                              : l10n.notConnected,
                          nameLabel: printerOk
                              ? '${l10n.name}: ${_assignment.printerName}'
                              : '${l10n.name}: N/A',
                          connected: printerOk,
                          onTap: () => _openSheet(BleDeviceSlot.printer),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: OutlinedButton.icon(
                  onPressed: _onReset,
                  icon: const Icon(Icons.restart_alt_rounded, size: 20),
                  label: Text(l10n.reset),
                  style: OutlinedButton.styleFrom(
                    minimumSize: kDbtActionButtonSize,
                    foregroundColor: Theme.of(context).colorScheme.error,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 3,
                child: DbtPrimaryButton(
                  label: l10n.next,
                  icon: Icons.arrow_forward_rounded,
                  onPressed: _onNext,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DeviceCard extends StatelessWidget {
  const _DeviceCard({
    required this.title,
    required this.macLabel,
    required this.nameLabel,
    required this.connected,
    required this.onTap,
  });

  final String title;
  final String macLabel;
  final String nameLabel;
  final bool connected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = connected ? AppColors.success : AppColors.error;
    return DbtCard(
      padding: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  DbtIconTile(
                    icon: connected
                        ? Icons.bluetooth_connected
                        : Icons.bluetooth_disabled,
                    color: bg,
                    size: 36,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: bg,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: bg),
                ],
              ),
              const SizedBox(height: 10),
              Text(macLabel),
              const SizedBox(height: 4),
              Text(nameLabel),
            ],
          ),
        ),
      ),
    );
  }
}

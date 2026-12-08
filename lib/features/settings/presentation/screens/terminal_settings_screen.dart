import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/terminal_settings_store.dart';
import '../../domain/terminal_settings.dart';
import 'ble_connection_screen.dart';

class TerminalSettingsScreen extends ConsumerStatefulWidget {
  const TerminalSettingsScreen({super.key});

  @override
  ConsumerState<TerminalSettingsScreen> createState() =>
      _TerminalSettingsScreenState();
}

class _TerminalSettingsScreenState
    extends ConsumerState<TerminalSettingsScreen> {
  TerminalSettingsValues _values = TerminalSettingsValues.empty;
  TerminalSettingsStore? _store;
  bool _hydrated = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_hydrated) return;
    _store = TerminalSettingsStore(ref.read(prefsServiceProvider));
    _values = _store!.load();
    _hydrated = true;
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final store = _store;
    if (store == null) return;
    if (!_values.isComplete) {
      context.showSnackBar(l10n.pleaseSelectAllTerminalSettings, isError: true);
      return;
    }
    await store.save(_values);
    if (!mounted) return;
    context.showSnackBar(l10n.terminalSettingsSaved);
    Navigator.of(context).maybePop();
  }

  Future<void> _reset() async {
    final l10n = AppLocalizations.of(context);
    final store = _store;
    if (store == null) return;
    await store.reset();
    if (!mounted) return;
    setState(() => _values = TerminalSettingsValues.empty);
    context.showSnackBar(l10n.terminalSettingsReset);
  }

  void _openBle() {
    context.pushNamed(
      RouteNames.bleConnection,
      extra: const BleConnectionArgs(fromTerminalSettings: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(
              title: l10n.terminalSettings,
              actions: [
                DbtHeaderAction(
                  icon: Icons.bluetooth,
                  tooltip: l10n.pairBluetoothDevices,
                  onPressed: _openBle,
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: ListView(
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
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
                          padding: const EdgeInsets.only(top: 4),
                          child: DbtCentered(
                            child: DbtRecordCard(
                              icon: Icons.bluetooth_searching,
                              color: const Color(0xFF1E88E5),
                              onTap: _openBle,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  DbtRecordTitle(l10n.pairBluetoothDevices),
                                  const SizedBox(height: 4),
                                  Text(
                                    l10n.deviceConnectionHint,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSurfaceVariant,
                                        ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.terminalSettingsHint,
                                    style: Theme.of(context).textTheme.bodySmall
                                        ?.copyWith(
                                          color: Theme.of(
                                            context,
                                          ).colorScheme.onSurfaceVariant,
                                        ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    DbtCentered(
                      child: DbtSectionCard(
                        icon: Icons.scale_outlined,
                        color: const Color(0xFF00897B),
                        title: l10n.weighingScale,
                        child: Column(
                          children: [
                            _OptionTile(
                              label: l10n.brand,
                              value: _matchOption(
                                _values.weightBrand,
                                TerminalSettingsOptions.weighingBrands,
                              ),
                              options: TerminalSettingsOptions.weighingBrands,
                              onChanged: (v) => setState(
                                () =>
                                    _values = _values.copyWith(weightBrand: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.baudRate,
                              value: _orNull(_values.weightBaud),
                              options: TerminalSettingsOptions.baudRates,
                              onChanged: (v) => setState(
                                () => _values = _values.copyWith(weightBaud: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.dataBits,
                              value: _orNull(_values.weightDataBit),
                              options: TerminalSettingsOptions.dataBits,
                              onChanged: (v) => setState(
                                () => _values = _values.copyWith(
                                  weightDataBit: v,
                                ),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.parity,
                              value: _orNull(_values.weightParity),
                              options: TerminalSettingsOptions.parityBits,
                              onChanged: (v) => setState(
                                () =>
                                    _values = _values.copyWith(weightParity: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.stopBits,
                              value: _orNull(_values.weightStopBit),
                              options: TerminalSettingsOptions.stopBits,
                              onChanged: (v) => setState(
                                () => _values = _values.copyWith(
                                  weightStopBit: v,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    DbtCentered(
                      child: DbtSectionCard(
                        icon: Icons.science_outlined,
                        color: const Color(0xFF1E88E5),
                        title: l10n.milkAnalyzer,
                        child: Column(
                          children: [
                            _OptionTile(
                              label: l10n.brand,
                              value: _matchOption(
                                _values.milkBrand,
                                TerminalSettingsOptions.milkAnalyzerBrands,
                              ),
                              options:
                                  TerminalSettingsOptions.milkAnalyzerBrands,
                              onChanged: (v) => setState(
                                () => _values = _values.copyWith(milkBrand: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.baudRate,
                              value: _orNull(_values.milkBaud),
                              options: TerminalSettingsOptions.baudRates,
                              onChanged: (v) => setState(
                                () => _values = _values.copyWith(milkBaud: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.dataBits,
                              value: _orNull(_values.milkDataBit),
                              options: TerminalSettingsOptions.dataBits,
                              onChanged: (v) => setState(
                                () =>
                                    _values = _values.copyWith(milkDataBit: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.parity,
                              value: _orNull(_values.milkParity),
                              options: TerminalSettingsOptions.parityBits,
                              onChanged: (v) => setState(
                                () => _values = _values.copyWith(milkParity: v),
                              ),
                            ),
                            _OptionTile(
                              label: l10n.stopBits,
                              value: _orNull(_values.milkStopBit),
                              options: TerminalSettingsOptions.stopBits,
                              onChanged: (v) => setState(
                                () =>
                                    _values = _values.copyWith(milkStopBit: v),
                              ),
                            ),
                          ],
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
                child: OutlinedButton(
                  onPressed: _reset,
                  style: OutlinedButton.styleFrom(
                    minimumSize: kDbtActionButtonSize,
                  ),
                  child: Text(l10n.reset),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DbtPrimaryButton(
                  label: l10n.save,
                  icon: Icons.save_outlined,
                  onPressed: _save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _orNull(String value) => value.isEmpty ? null : value;

  String? _matchOption(String stored, List<String> options) {
    if (stored.isEmpty) return null;
    for (final option in options) {
      if (option.toUpperCase() == stored.toUpperCase()) return option;
    }
    return null;
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final String label;
  final String? value;
  final List<String> options;
  final ValueChanged<String> onChanged;

  Future<void> _pick(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final selected = value != null && options.contains(value) ? value : null;
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: label,
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: selected,
      options: [
        for (final option in options)
          DbtPickerOption(value: option, title: option),
      ],
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final selected = value != null && options.contains(value);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DbtFieldLabel(label),
          DbtSelectorTile(
            selected: selected,
            title: selected ? value! : '',
            placeholder: l10n.select,
            icon: Icons.tune_outlined,
            placeholderIcon: Icons.tune_outlined,
            onTap: () => _pick(context),
          ),
        ],
      ),
    );
  }
}

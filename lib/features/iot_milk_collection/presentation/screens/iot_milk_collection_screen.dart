import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../../farmer_shift_collection/data/models/farmer_shift_models.dart';
import '../providers/iot_milk_collection_providers.dart';

/// BLE IoT milk collection — native `ActivityMilkCollectionDashboardBle` MVP.
class IotMilkCollectionScreen extends ConsumerStatefulWidget {
  const IotMilkCollectionScreen({super.key});

  @override
  ConsumerState<IotMilkCollectionScreen> createState() =>
      _IotMilkCollectionScreenState();
}

class _IotMilkCollectionScreenState
    extends ConsumerState<IotMilkCollectionScreen> {
  Future<void> _pickDate() async {
    final state = ref.read(iotMilkCollectionControllerProvider);
    final initial =
        AppDateUtils.tryParseApi(state.selectedDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 2),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) {
      await ref
          .read(iotMilkCollectionControllerProvider.notifier)
          .setDate(picked);
    }
  }

  Future<void> _pickFarmer(IotMilkCollectionState state) async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.selectFarmer,
      searchHint: l10n.searchFarmer,
      emptyText: l10n.noFarmersFound,
      selected: state.selectedMpCode,
      options: [
        for (final farmer in state.farmers)
          dbtFarmerOption(
            value: farmer.mpCode ?? '',
            name: farmer.mpName,
            code: farmer.mpCodeVlcUploader ?? farmer.mpCode,
            fatherName: farmer.fatherName,
          ),
      ],
    );
    if (picked != null) {
      await ref
          .read(iotMilkCollectionControllerProvider.notifier)
          .selectFarmer(picked);
    }
  }

  Future<void> _promptReconnect() async {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Text(l10n.muxConnectionLost),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.reconnectMux),
          ),
        ],
      ),
    );
    if (ok == true && mounted) {
      await ref.read(iotMilkCollectionControllerProvider.notifier).connectMux();
    }
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.deleteIotCollectionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(iotMilkCollectionControllerProvider.notifier).delete();
    }
  }

  Future<void> _showSaveSuccess(IotMilkCollectionState state) async {
    final l10n = AppLocalizations.of(context);
    final rate = state.lastSaveRate;
    final amount = state.lastSaveAmount;
    final detail = StringBuffer(l10n.dataAddedSuccessfully);
    if (state.showRateAmount &&
        ((rate != null && rate.isNotEmpty) ||
            (amount != null && amount.isNotEmpty))) {
      detail.write('\n${l10n.rate}: ${rate ?? '-'}');
      detail.write('\n${l10n.amount}: ${amount ?? '-'}');
    }

    if (!mounted) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Text(detail.toString()),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.ok),
          ),
        ],
      ),
    );
    final printError = await ref
        .read(iotMilkCollectionControllerProvider.notifier)
        .afterSaveAcknowledged(printSlip: true);
    if (!mounted) return;
    if (printError != null) {
      context.showSnackBar(l10n.slipPrintFailed, isError: true);
    } else if (ref
        .read(prefsServiceProvider)
        .getString(StorageKeys.prefPrinterDevice)
        .isNotEmpty) {
      context.showSnackBar(l10n.slipPrintedSuccessfully);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(iotMilkCollectionControllerProvider);
    final controller = ref.read(iotMilkCollectionControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<IotMilkCollectionState>(iotMilkCollectionControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null &&
          next.message != prev?.message &&
          next.message != 'Data added successfully') {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.message == 'Data added successfully' &&
          prev?.message != next.message) {
        _showSaveSuccess(next);
      }
      final wasConnected = prev?.muxConnected ?? false;
      final status = next.muxStatus.toLowerCase();
      if (wasConnected &&
          !next.muxConnected &&
          status.contains('disconnect') &&
          prev?.muxStatus != next.muxStatus) {
        _promptReconnect();
      }
    });

    final farmer = state.farmers
        .where((f) => f.mpCode == state.selectedMpCode)
        .firstOrNull;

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
              title: l10n.iotMilkCollection,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
              actions: [
                DbtHeaderAction(
                  icon: Icons.bluetooth_searching,
                  tooltip: l10n.reconnectMux,
                  onPressed: state.isBusy ? null : controller.connectMux,
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading || state.isBusy,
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
                              child: Column(
                                children: [
                                  _MuxStatusBar(
                                    connected: state.muxConnected,
                                    status: state.muxStatus.isEmpty
                                        ? (state.muxConnected
                                              ? l10n.muxReady
                                              : l10n.muxDisconnected)
                                        : state.muxStatus,
                                  ),
                                  const SizedBox(height: 12),
                                  DbtSectionCard(
                                    icon: Icons.person_outline_rounded,
                                    color: const Color(0xFF1E88E5),
                                    title: l10n.farmer,
                                    child: Column(
                                      children: [
                                        DbtFieldTile(
                                          icon: Icons.calendar_month_outlined,
                                          label: l10n.date,
                                          value: state.selectedDate,
                                          placeholder: l10n.select,
                                          onTap: _pickDate,
                                        ),
                                        const SizedBox(height: 12),
                                        DbtSelectorTile(
                                          selected:
                                              state.selectedMpCode.isNotEmpty,
                                          title: (farmer?.mpName ?? '').trim(),
                                          subtitle:
                                              farmer?.mpCodeVlcUploader ??
                                              state.selectedMpCode,
                                          placeholder: l10n.selectFarmer,
                                          onTap: () => _pickFarmer(state),
                                        ),
                                        const SizedBox(height: 12),
                                        DbtFieldLabel(l10n.shift),
                                        DbtSegmentedChoice(
                                          selected: state.shift,
                                          onSelected: controller.setShift,
                                          options: [
                                            DbtChoice(
                                              value: 'M',
                                              label: l10n.morning,
                                              icon: Icons.wb_sunny_outlined,
                                            ),
                                            DbtChoice(
                                              value: 'E',
                                              label: l10n.evening,
                                              icon: Icons.nights_stay_outlined,
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        DbtFieldLabel(l10n.uom),
                                        DbtSegmentedChoice(
                                          selected: state.uom,
                                          onSelected: controller.setUom,
                                          options: [
                                            for (final uom in state.uomOptions)
                                              DbtChoice(value: uom, label: uom),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                        child: DbtCentered(
                          child: DbtSectionCard(
                            icon: Icons.speed_outlined,
                            color: const Color(0xFF00A99D),
                            title: l10n.liveReadings,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: _ReadingTile(
                                        label: l10n.qty,
                                        value: state.qty.isEmpty
                                            ? '—'
                                            : state.qty,
                                        emphasize: state.weightNegative,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _ReadingTile(
                                        label: l10n.fat,
                                        value: state.fat.isEmpty
                                            ? '—'
                                            : state.fat,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _ReadingTile(
                                        label: l10n.snf,
                                        value: state.snf.isEmpty
                                            ? '—'
                                            : state.snf,
                                      ),
                                    ),
                                  ],
                                ),
                                if (state.weightNegative) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    l10n.negativeWeightDetected,
                                    style: const TextStyle(
                                      color: AppColors.error,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                        child: DbtCentered(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              DbtSectionTitle(
                                title: l10n.shiftSummary,
                                count: state.summary.isEmpty
                                    ? null
                                    : '${state.summary.length}',
                              ),
                              const SizedBox(height: 10),
                              if (state.totals != null) ...[
                                _TotalsBar(
                                  totals: state.totals!,
                                  showRate: state.showRateAmount,
                                ),
                                const SizedBox(height: 10),
                              ],
                              if (state.summary.isEmpty)
                                DbtEmptyState(message: l10n.noSummaryRecords)
                              else
                                for (final row in state.summary) ...[
                                  _SummaryTile(
                                    row: row,
                                    showRate: state.showRateAmount,
                                  ),
                                  const SizedBox(height: 10),
                                ],
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: Row(
            children: [
              Expanded(
                child: DbtDeleteButton(
                  label: l10n.delete,
                  onPressed: state.isBusy ? null : _confirmDelete,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: state.isBusy || !state.muxConnected
                      ? null
                      : controller.tare,
                  icon: const Icon(Icons.balance, size: 18),
                  label: Text(l10n.tare),
                  style: OutlinedButton.styleFrom(
                    minimumSize: kDbtActionButtonSize,
                    foregroundColor: AppColors.brandBlue,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DbtPrimaryButton(
                  label: l10n.submit,
                  icon: Icons.check_rounded,
                  onPressed: state.isBusy ? null : controller.save,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MuxStatusBar extends StatelessWidget {
  const _MuxStatusBar({required this.connected, required this.status});

  final bool connected;
  final String status;

  @override
  Widget build(BuildContext context) {
    final color = connected ? AppColors.success : AppColors.error;
    return DbtCard(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          DbtIconTile(
            icon: connected
                ? Icons.bluetooth_connected
                : Icons.bluetooth_disabled,
            color: color,
            size: 36,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              status,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: color,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ReadingTile extends StatelessWidget {
  const _ReadingTile({
    required this.label,
    required this.value,
    this.emphasize = false,
  });

  final String label;
  final String value;
  final bool emphasize;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = emphasize ? AppColors.error : theme.colorScheme.onSurface;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: emphasize
            ? AppColors.error.withValues(alpha: 0.08)
            : theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: emphasize
              ? AppColors.error
              : theme.colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Column(
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalsBar extends StatelessWidget {
  const _TotalsBar({required this.totals, required this.showRate});

  final ShiftTotalItem totals;
  final bool showRate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DbtCard(
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          DbtValuePill(label: l10n.samples, value: totals.samples ?? '-'),
          DbtValuePill(label: l10n.qty, value: totals.qty ?? '-'),
          DbtValuePill(label: l10n.fat, value: totals.fat ?? '-'),
          DbtValuePill(label: l10n.snf, value: totals.snf ?? '-'),
          if (showRate) ...[
            DbtValuePill(label: l10n.rate, value: totals.rate ?? '-'),
            DbtValuePill(label: l10n.amount, value: totals.amount ?? '-'),
          ],
        ],
      ),
    );
  }
}

class _SummaryTile extends StatelessWidget {
  const _SummaryTile({required this.row, required this.showRate});

  final ShiftSummaryRow row;
  final bool showRate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final qty = '${row.qty ?? '-'} ${row.uom ?? ''}'.trim();
    return DbtRecordCard(
      icon: Icons.water_drop_outlined,
      color: const Color(0xFF1E88E5),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle('${row.mpCode ?? ''} · Mix'),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.qty, value: qty),
              DbtValuePill(label: l10n.fat, value: row.fat ?? '-'),
              DbtValuePill(label: l10n.snf, value: row.snf ?? '-'),
              if (showRate)
                DbtValuePill(label: l10n.amount, value: row.amount ?? '-'),
            ],
          ),
        ],
      ),
    );
  }
}

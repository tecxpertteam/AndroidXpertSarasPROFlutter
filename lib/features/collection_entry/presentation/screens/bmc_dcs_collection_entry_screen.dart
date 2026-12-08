import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../data/models/collection_entry_models.dart';
import '../providers/bmc_dcs_collection_providers.dart';
import '../utils/bmc_dcs_day_sheet_pdf.dart';
import '../utils/bmc_dcs_day_sheet_pdf_sharer.dart';
import '../utils/bmc_dcs_summary.dart';
import '../widgets/bmc_dcs_form_fields.dart';
import '../widgets/bmc_dcs_search_picker.dart';
import '../widgets/bmc_dcs_summary_table.dart';
import '../widgets/bmc_dcs_trip_card.dart';

/// Native `CollectionEntryActivity` — BMC / DCS day sheet.
class BmcDcsCollectionEntryScreen extends ConsumerWidget {
  const BmcDcsCollectionEntryScreen({super.key});

  Future<void> _pickDate(
    BuildContext context,
    BmcDcsCollectionController controller,
    BmcDcsCollectionState state,
  ) async {
    if (state.isPosted) return;
    final now = DateTime.now();
    final initial = AppDateUtils.tryParseApi(state.selectedDate) ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) await controller.setDate(picked);
  }

  Future<void> _pickTime(
    BuildContext context,
    String current,
    ValueChanged<String> onPicked,
  ) async {
    final parts = current.split(':');
    final now = TimeOfDay.now();
    final initial = TimeOfDay(
      hour: int.tryParse(parts.isNotEmpty ? parts[0] : '') ?? now.hour,
      minute: int.tryParse(parts.length > 1 ? parts[1] : '') ?? now.minute,
    );
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null || !context.mounted) return;
    final hh = picked.hour.toString().padLeft(2, '0');
    final mm = picked.minute.toString().padLeft(2, '0');
    onPicked('$hh:$mm');
  }

  Future<void> _pickTanker(
    BuildContext context,
    WidgetRef ref,
    int tripIndex,
    BmcDcsCollectionState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    final trip = state.trips[tripIndex];
    final tankers = [...state.tankers];
    if (trip.vehicleNo.trim().isNotEmpty &&
        !tankers.contains(trip.vehicleNo.trim())) {
      tankers.insert(0, trip.vehicleNo.trim());
    }
    if (tankers.isEmpty) {
      context.showSnackBar(l10n.pleaseMapRouteWithDcs, isError: true);
      return;
    }
    final selected = await showBmcSearchPicker<String>(
      context: context,
      title: l10n.selectTanker,
      searchHint: l10n.searchTanker,
      items: tankers,
      labelOf: (t) => t,
      isSelected: (t) => t == trip.vehicleNo,
    );
    if (selected != null && context.mounted) {
      ref
          .read(bmcDcsCollectionControllerProvider.notifier)
          .applyTankerToTrip(tripIndex, selected);
    }
  }

  Future<void> _pickRoute(
    BuildContext context,
    WidgetRef ref,
    int tripIndex,
    BmcDcsCollectionState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    final routes = usableBmcRoutes(state.routes);
    if (routes.isEmpty) {
      context.showSnackBar(l10n.pleaseMapRouteWithDcs, isError: true);
      return;
    }
    final current = state.trips[tripIndex].routeCode;
    final selected = await showBmcSearchPicker<BmcRouteItem>(
      context: context,
      title: l10n.selectRoute,
      searchHint: l10n.searchRoute,
      items: routes,
      labelOf: (r) => bmcRouteLabel(r),
      subtitleOf: (r) => (r.tankerName ?? '').trim(),
      searchTextOf: (r) =>
          '${r.code ?? ''} ${r.name ?? ''} ${r.tankerName ?? ''}',
      isSelected: (r) => (r.code ?? '') == current,
    );
    if (selected != null && context.mounted) {
      ref
          .read(bmcDcsCollectionControllerProvider.notifier)
          .applyRouteToTrip(tripIndex, selected.code);
    }
  }

  Future<void> _addTripSamples(
    BuildContext context,
    WidgetRef ref,
    BmcDcsCollectionState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!state.canAddTrips) {
      context.showSnackBar(l10n.milkNotPicked, isError: true);
      return;
    }

    final tripChoice = await showDialog<int>(
      context: context,
      builder: (ctx) => _SelectTripDialog(
        tripNumbers: state.distinctTripNumbers,
        nextTripNumber: state.maxTripNumber + 1,
      ),
    );
    if (tripChoice == null || !context.mounted) return;

    final countCtrl = TextEditingController(text: '1');
    final sampleCount = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.enterSampleCount),
        content: TextField(
          controller: countCtrl,
          keyboardType: TextInputType.number,
          autofocus: true,
          decoration: InputDecoration(
            labelText: l10n.enterSampleCount,
            border: const OutlineInputBorder(),
          ),
          onSubmitted: (_) {
            final n = int.tryParse(countCtrl.text.trim()) ?? 0;
            Navigator.pop(ctx, n);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final n = int.tryParse(countCtrl.text.trim()) ?? 0;
              Navigator.pop(ctx, n);
            },
            child: Text(l10n.add),
          ),
        ],
      ),
    );
    countCtrl.dispose();
    if (sampleCount == null || !context.mounted) return;
    if (sampleCount <= 0) {
      context.showSnackBar(l10n.pleaseEnterSampleCount, isError: true);
      return;
    }
    ref
        .read(bmcDcsCollectionControllerProvider.notifier)
        .addSamples(tripNo: tripChoice, sampleCount: sampleCount);
  }

  Future<void> _exportPdf(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(bmcDcsCollectionControllerProvider);
    if (state.trips.isEmpty) {
      context.showSnackBar(l10n.pleaseAddCompleteTrip, isError: true);
      return;
    }
    final defaultName = 'Saras_Pdf${DateTime.now().millisecondsSinceEpoch}';
    final nameCtrl = TextEditingController(text: defaultName);
    final confirmed = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.pdfFileName),
        content: TextField(
          controller: nameCtrl,
          decoration: InputDecoration(labelText: l10n.pdfFileName),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, nameCtrl.text.trim()),
            child: Text(l10n.create),
          ),
        ],
      ),
    );
    nameCtrl.dispose();
    if (confirmed == null || !context.mounted) return;

    final prefs = ref.read(prefsServiceProvider);
    try {
      final bytes = await BmcDcsDaySheetPdf.build(
        state: state,
        mccName: prefs.mccName,
        userName: prefs.currentUserName,
      );
      await BmcDcsDaySheetPdfSharer.sharePdf(
        bytes: bytes,
        fileName: confirmed.isEmpty ? defaultName : confirmed,
      );
      if (context.mounted) {
        context.showSnackBar(l10n.pdfCreatedSuccessfully);
      }
    } catch (_) {
      if (context.mounted) {
        context.showSnackBar(l10n.issueWhileCreatingPdf, isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(bmcDcsCollectionControllerProvider);
    final controller = ref.read(bmcDcsCollectionControllerProvider.notifier);

    ref.listen<BmcDcsCollectionState>(bmcDcsCollectionControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final locked = state.isPosted || !state.entryAllowed;
    final prefs = ref.watch(prefsServiceProvider);
    final mccCode = prefs.mccCodeVlcUploader.trim().isNotEmpty
        ? prefs.mccCodeVlcUploader.trim()
        : prefs.mccCode.trim();
    final mccTitle = [
      if (prefs.mccName.trim().isNotEmpty) prefs.mccName.trim(),
      if (mccCode.isNotEmpty) '[$mccCode]',
    ].join(' ');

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
              title: l10n.menuBmcEntry,
              subtitle: mccTitle.isEmpty ? null : mccTitle,
              actions: [
                if (state.canAddTrips)
                  DbtHeaderAction(
                    icon: Icons.add_rounded,
                    tooltip: l10n.newTrip,
                    onPressed: state.isLoading || state.isBusy
                        ? null
                        : () => _addTripSamples(context, ref, state),
                  ),
                DbtHeaderAction(
                  icon: Icons.picture_as_pdf_outlined,
                  tooltip: l10n.exportPdf,
                  onPressed:
                      state.isLoading || state.isBusy || state.trips.isEmpty
                      ? null
                      : () => _exportPdf(context, ref),
                ),
                DbtHeaderAction(
                  icon: Icons.refresh_rounded,
                  tooltip: l10n.refresh,
                  onPressed: state.isLoading || state.isBusy
                      ? null
                      : controller.loadDay,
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
                                  if (state.isPosted)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: DbtLockedBanner(
                                        message: l10n.collectionPostedLocked,
                                      ),
                                    )
                                  else if (!state.entryAllowed)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: DbtLockedBanner(
                                        message: l10n.bmcEntryWindowExpired,
                                      ),
                                    ),
                                  BmcDcsSummaryTable(summary: state.summary),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                        child: DbtCentered(
                          child: Column(
                            children: [
                              BmcDcsSection(
                                icon: Icons.fact_check_outlined,
                                color: const Color(0xFF1E88E5),
                                title: l10n.details,
                                trailing: state.gaugeMode
                                    ? Chip(
                                        visualDensity: VisualDensity.compact,
                                        avatar: const Icon(
                                          Icons.speed,
                                          size: 16,
                                        ),
                                        label: Text(l10n.gaugeModeOn),
                                      )
                                    : null,
                                child: Column(
                                  children: [
                                    BmcDcsPickerField(
                                      label: l10n.date,
                                      value: state.selectedDate ?? '',
                                      enabled:
                                          !locked && !state.limits.todayOnly,
                                      icon: Icons.calendar_today_outlined,
                                      placeholder: l10n.selectPlease,
                                      onTap: () =>
                                          _pickDate(context, controller, state),
                                    ),
                                    const SizedBox(height: 8),
                                    BmcDcsMetricRow(
                                      children: [
                                        BmcDcsPickerField(
                                          label: l10n.arriveTime,
                                          value: state.arriveTime,
                                          enabled: !locked,
                                          icon: Icons.access_time,
                                          onTap: () => _pickTime(
                                            context,
                                            state.arriveTime,
                                            (v) => controller.updateHeader(
                                              arriveTime: v,
                                            ),
                                          ),
                                        ),
                                        BmcDcsPickerField(
                                          label: l10n.dispatchTime,
                                          value: state.dispatchTime,
                                          enabled: !locked,
                                          icon: Icons.access_time,
                                          onTap: () => _pickTime(
                                            context,
                                            state.dispatchTime,
                                            (v) => controller.updateHeader(
                                              dispatchTime: v,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    BmcDcsTextField(
                                      label: l10n.truckSheetSno,
                                      value: state.truckSheetSNo,
                                      enabled: !locked,
                                      onChanged: (v) => controller.updateHeader(
                                        truckSheetSNo: v,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    BmcDcsTextField(
                                      label: l10n.driver,
                                      value: state.driverName,
                                      enabled: !locked,
                                      onChanged: (v) => controller.updateHeader(
                                        driverName: v,
                                      ),
                                    ),
                                    if (state.lastBmc == '1') ...[
                                      const SizedBox(height: 8),
                                      BmcDcsTextField(
                                        label: l10n.sealNo,
                                        value: state.lastBmcSealNo,
                                        enabled: !locked,
                                        onChanged: (v) => controller
                                            .updateHeader(lastBmcSealNo: v),
                                      ),
                                    ],
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(l10n.lastBmc),
                                      value: state.lastBmc == '1',
                                      onChanged: locked
                                          ? null
                                          : (v) => controller.updateHeader(
                                              lastBmc: v ? '1' : '0',
                                            ),
                                    ),
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(l10n.partialDispatch),
                                      value: state.partialDispatch == '1',
                                      onChanged: locked
                                          ? null
                                          : (v) => controller.updateHeader(
                                              partialDispatch: v ? '1' : '0',
                                            ),
                                    ),
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(l10n.milkNotPicked),
                                      value: state.milkNotPicked == '1',
                                      onChanged: locked
                                          ? null
                                          : (v) => controller.updateHeader(
                                              milkNotPicked: v ? '1' : '0',
                                            ),
                                    ),
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(l10n.noClusterDcs),
                                      value: state.noClusterDcs == '1',
                                      onChanged: locked
                                          ? null
                                          : controller.setNoClusterDcs,
                                    ),
                                    BmcDcsTextField(
                                      label: l10n.remarks,
                                      value: state.remarks,
                                      enabled: !locked,
                                      onChanged: (v) =>
                                          controller.updateHeader(remarks: v),
                                    ),
                                  ],
                                ),
                              ),
                              BmcDcsSection(
                                icon: Icons.water_drop_outlined,
                                color: const Color(0xFF00A99D),
                                title: l10n.ownBmc,
                                child: Column(
                                  children: [
                                    BmcDcsShiftBlock(
                                      shiftLabel: l10n.morning,
                                      qty: state.ownBmcQty,
                                      fat: state.ownBmcFat,
                                      snf: state.ownBmcSnf,
                                      enabled: !locked,
                                      qtyLabel: l10n.qty,
                                      fatLabel: l10n.fat,
                                      snfLabel: l10n.snf,
                                      onQty: (v) =>
                                          controller.updateHeader(ownBmcQty: v),
                                      onFat: (v) =>
                                          controller.updateHeader(ownBmcFat: v),
                                      onSnf: (v) =>
                                          controller.updateHeader(ownBmcSnf: v),
                                    ),
                                    const SizedBox(height: 10),
                                    BmcDcsShiftBlock(
                                      shiftLabel: l10n.evening,
                                      qty: state.ownBmcQtyE,
                                      fat: state.ownBmcFatE,
                                      snf: state.ownBmcSnfE,
                                      enabled: !locked,
                                      qtyLabel: l10n.qty,
                                      fatLabel: l10n.fat,
                                      snfLabel: l10n.snf,
                                      onQty: (v) => controller.updateHeader(
                                        ownBmcQtyE: v,
                                      ),
                                      onFat: (v) => controller.updateHeader(
                                        ownBmcFatE: v,
                                      ),
                                      onSnf: (v) => controller.updateHeader(
                                        ownBmcSnfE: v,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              BmcDcsSection(
                                icon: Icons.storefront_outlined,
                                color: const Color(0xFFF57C00),
                                title: l10n.localSale,
                                child: Column(
                                  children: [
                                    BmcDcsShiftBlock(
                                      shiftLabel: l10n.morning,
                                      qty: state.looseQty,
                                      fat: state.looseFat,
                                      snf: state.looseSnf,
                                      enabled: !locked,
                                      qtyLabel: l10n.qty,
                                      fatLabel: l10n.fat,
                                      snfLabel: l10n.snf,
                                      onQty: (v) =>
                                          controller.updateHeader(looseQty: v),
                                      onFat: (v) =>
                                          controller.updateHeader(looseFat: v),
                                      onSnf: (v) =>
                                          controller.updateHeader(looseSnf: v),
                                    ),
                                    const SizedBox(height: 10),
                                    BmcDcsShiftBlock(
                                      shiftLabel: l10n.evening,
                                      qty: state.looseQtyE,
                                      fat: state.looseFatE,
                                      snf: state.looseSnfE,
                                      enabled: !locked,
                                      qtyLabel: l10n.qty,
                                      fatLabel: l10n.fat,
                                      snfLabel: l10n.snf,
                                      onQty: (v) =>
                                          controller.updateHeader(looseQtyE: v),
                                      onFat: (v) =>
                                          controller.updateHeader(looseFatE: v),
                                      onSnf: (v) =>
                                          controller.updateHeader(looseSnfE: v),
                                    ),
                                  ],
                                ),
                              ),
                              BmcDcsSection(
                                icon: Icons.local_shipping_outlined,
                                color: const Color(0xFF7E57C2),
                                title: l10n.trip,
                                subtitle: state.routes.isEmpty
                                    ? l10n.pleaseMapRouteWithDcs
                                    : '${l10n.route}: ${state.routeCount}  ·  '
                                          '${l10n.trip}: ${state.trips.length}',
                                trailing: state.canAddTrips
                                    ? TextButton.icon(
                                        onPressed: () => _addTripSamples(
                                          context,
                                          ref,
                                          state,
                                        ),
                                        icon: const Icon(Icons.add, size: 18),
                                        label: Text(l10n.add),
                                      )
                                    : null,
                                child: state.trips.isEmpty
                                    ? Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 12,
                                        ),
                                        child: Text(
                                          l10n.pleaseAddCompleteTrip,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyMedium
                                              ?.copyWith(
                                                color: Theme.of(
                                                  context,
                                                ).colorScheme.onSurfaceVariant,
                                              ),
                                        ),
                                      )
                                    : Column(
                                        children: [
                                          for (
                                            var i = 0;
                                            i < state.trips.length;
                                            i++
                                          )
                                            BmcDcsTripCard(
                                              index: i,
                                              trip: state.trips[i],
                                              state: state,
                                              locked: locked,
                                              onPickRoute: () => _pickRoute(
                                                context,
                                                ref,
                                                i,
                                                state,
                                              ),
                                              onPickTanker: () => _pickTanker(
                                                context,
                                                ref,
                                                i,
                                                state,
                                              ),
                                              onRemove: () =>
                                                  controller.removeTrip(i),
                                              onChanged: (trip) => controller
                                                  .updateTrip(i, trip),
                                              onSiloSelected: (silo) =>
                                                  controller.applySiloToTrip(
                                                    i,
                                                    silo,
                                                  ),
                                              onGazeReading: (v) => controller
                                                  .applyGazeReading(i, v),
                                            ),
                                        ],
                                      ),
                              ),
                              if (state.noClusterDcs == '0')
                                BmcDcsSection(
                                  icon: Icons.warehouse_outlined,
                                  color: const Color(0xFF43A047),
                                  title:
                                      '${l10n.dcs} (${state.clusterDcs.length})',
                                  child: state.clusterDcs.isEmpty
                                      ? Text(l10n.noDataFound)
                                      : Column(
                                          children: [
                                            for (final d in state.clusterDcs)
                                              _ClusterDcsTile(row: d),
                                          ],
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
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : DbtActionBar(
                child: state.showSubmit
                    ? Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: locked || state.isBusy
                                  ? null
                                  : controller.save,
                              icon: const Icon(Icons.save_outlined, size: 20),
                              label: Text(l10n.save),
                              style: OutlinedButton.styleFrom(
                                minimumSize: kDbtActionButtonSize,
                                foregroundColor: AppColors.brandBlue,
                                side: BorderSide(
                                  color: (locked || state.isBusy)
                                      ? Theme.of(
                                          context,
                                        ).colorScheme.outlineVariant
                                      : AppColors.brandBlue,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: DbtPrimaryButton(
                              label: l10n.submit,
                              icon: Icons.check_rounded,
                              onPressed: locked || state.isBusy
                                  ? null
                                  : controller.post,
                            ),
                          ),
                        ],
                      )
                    : DbtPrimaryButton(
                        label: l10n.save,
                        icon: Icons.save_outlined,
                        onPressed: locked || state.isBusy
                            ? null
                            : controller.save,
                      ),
              ),
      ),
    );
  }
}

class _ClusterDcsTile extends StatelessWidget {
  const _ClusterDcsTile({required this.row});

  final DcsMobileRow row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shift = (row.iShift ?? '').trim();
    final mark = shift.isEmpty ? '?' : shift[0];
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: CircleAvatar(
        radius: 16,
        backgroundColor: AppColors.primary.withValues(alpha: 0.12),
        child: Text(
          mark,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      title: Text(
        '${row.vlcName ?? ''} [${row.vlcCodeUploader ?? row.vlcCode ?? ''}]',
      ),
      subtitle: Text(
        '${l10n.shift}: ${row.iShift ?? ''} · '
        '${l10n.qty}: ${row.qty ?? ''} · '
        '${l10n.fat}: ${row.fat ?? ''} · '
        '${l10n.snf}: ${row.snf ?? ''}',
      ),
    );
  }
}

class _SelectTripDialog extends StatelessWidget {
  const _SelectTripDialog({
    required this.tripNumbers,
    required this.nextTripNumber,
  });

  final List<int> tripNumbers;
  final int nextTripNumber;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.selectTripNumber),
      content: SizedBox(
        width: double.maxFinite,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (tripNumbers.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  l10n.noDataFound,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 280),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: tripNumbers.length,
                  separatorBuilder: (_, _) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final n = tripNumbers[index];
                    return ListTile(
                      title: Text('${l10n.trip} $n'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => Navigator.pop(context, n),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton.icon(
          onPressed: () => Navigator.pop(context, nextTripNumber),
          icon: const Icon(Icons.add),
          label: Text(l10n.newTrip),
        ),
      ],
    );
  }
}

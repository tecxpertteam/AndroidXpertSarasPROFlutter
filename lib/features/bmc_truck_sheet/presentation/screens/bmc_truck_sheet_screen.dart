import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/bmc_truck_sheet_models.dart';
import '../providers/bmc_truck_sheet_providers.dart';
import '../utils/bmc_truck_sheet_exporter.dart';

class BmcTruckSheetScreen extends ConsumerWidget {
  const BmcTruckSheetScreen({super.key});

  Future<void> _pickDate(
    BuildContext context,
    BmcTruckSheetController controller,
    String? current,
  ) async {
    final initial = AppDateUtils.tryParseApi(current) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 5),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) await controller.setDate(picked);
  }

  String _mccCode(WidgetRef ref) {
    final prefs = ref.read(prefsServiceProvider);
    return prefs.mccCodeVlcUploader.isNotEmpty
        ? prefs.mccCodeVlcUploader
        : prefs.mccCode;
  }

  Future<String?> _askFileName(
    BuildContext context, {
    required String title,
    required String defaultName,
  }) async {
    final l10n = AppLocalizations.of(context);
    final nameCtrl = TextEditingController(text: defaultName);
    final confirmed = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: TextField(
          controller: nameCtrl,
          decoration: InputDecoration(labelText: title),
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
    return confirmed;
  }

  Future<void> _exportCsv(
    BuildContext context,
    WidgetRef ref,
    BmcTruckSheetState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    final data = state.data;
    if (data == null || data.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await BmcTruckSheetExporter.shareCsv(
        l10n: l10n,
        mccName: prefs.mccName,
        mccCode: _mccCode(ref),
        date: state.date ?? '',
        data: data,
      );
    } catch (e) {
      if (context.mounted) {
        context.showSnackBar('${l10n.unableToExport}: $e', isError: true);
      }
    }
  }

  Future<void> _exportPdf(
    BuildContext context,
    WidgetRef ref,
    BmcTruckSheetState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    final data = state.data;
    if (data == null || data.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final defaultName = 'Saras_Pdf$stamp';
    final name = await _askFileName(
      context,
      title: l10n.pdfFileName,
      defaultName: defaultName,
    );
    if (name == null || !context.mounted) return;
    final prefs = ref.read(prefsServiceProvider);
    try {
      await BmcTruckSheetExporter.sharePdf(
        l10n: l10n,
        mccName: prefs.mccName,
        mccCode: _mccCode(ref),
        date: state.date ?? '',
        data: data,
        fileName: name.isEmpty ? defaultName : name,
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

  Future<void> _exportExcel(
    BuildContext context,
    WidgetRef ref,
    BmcTruckSheetState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    final data = state.data;
    if (data == null || data.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final defaultName = 'Saras_Excel$stamp';
    final name = await _askFileName(
      context,
      title: l10n.excelFileName,
      defaultName: defaultName,
    );
    if (name == null || !context.mounted) return;
    final prefs = ref.read(prefsServiceProvider);
    try {
      await BmcTruckSheetExporter.shareExcel(
        l10n: l10n,
        mccName: prefs.mccName,
        mccCode: _mccCode(ref),
        date: state.date ?? '',
        data: data,
        fileName: name.isEmpty ? defaultName : name,
      );
      if (context.mounted) {
        context.showSnackBar(l10n.excelCreatedSuccessfully);
      }
    } catch (_) {
      if (context.mounted) {
        context.showSnackBar(l10n.issueWhileCreatingExcel, isError: true);
      }
    }
  }

  void _onMenuSelected(
    BuildContext context,
    WidgetRef ref,
    BmcTruckSheetState state,
    String value,
  ) {
    switch (value) {
      case 'pdf':
        _exportPdf(context, ref, state);
      case 'excel':
        _exportExcel(context, ref, state);
      case 'csv':
        _exportCsv(context, ref, state);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(bmcTruckSheetControllerProvider);
    final controller = ref.read(bmcTruckSheetControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);
    final data = state.data;
    final header = data?.header;

    ref.listen<BmcTruckSheetState>(bmcTruckSheetControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final mccLabel = prefs.mccCodeVlcUploader.isNotEmpty
        ? prefs.mccCodeVlcUploader
        : prefs.mccCode;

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
              title: l10n.menuBmcTruckSheet,
              subtitle: '${prefs.mccName} [$mccLabel]',
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: data != null && !data.isEmpty,
                  onSelected: (value) =>
                      _onMenuSelected(context, ref, state, value),
                  items: [
                    PopupMenuItem(value: 'pdf', child: Text(l10n.exportPdf)),
                    PopupMenuItem(
                      value: 'excel',
                      child: Text(l10n.exportExcel),
                    ),
                    PopupMenuItem(value: 'csv', child: Text(l10n.exportCsv)),
                  ],
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(
                        child: Stack(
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
                                  child: DbtFieldTile(
                                    icon: Icons.calendar_month_outlined,
                                    label: l10n.date,
                                    value: state.date,
                                    placeholder: l10n.select,
                                    onTap: () => _pickDate(
                                      context,
                                      controller,
                                      state.date,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (state.hasLoaded && (data == null || data.isEmpty))
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: state.isBusy
                              ? const SizedBox.shrink()
                              : DbtEmptyState(message: l10n.noRecordFound),
                        )
                      else ...[
                        if (header != null) ...[
                          _sectionTitle('Own BMC Qty'),
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                            sliver: SliverList.separated(
                              itemCount: 2,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                final morning = index == 0;
                                return DbtCentered(
                                  child: _MetricCard(
                                    title: morning
                                        ? l10n.morning
                                        : l10n.evening,
                                    icon: morning
                                        ? Icons.wb_sunny_outlined
                                        : Icons.nights_stay_outlined,
                                    color: morning
                                        ? const Color(0xFFF57C00)
                                        : const Color(0xFF5C6BC0),
                                    remarks: header.remarks,
                                    remarksLabel: l10n.remarks,
                                    pills: [
                                      DbtValuePill(
                                        label: l10n.qty,
                                        value: morning
                                            ? (header.ownBmcQty ?? '-')
                                            : (header.ownBmcQtyE ?? '-'),
                                      ),
                                      DbtValuePill(
                                        label: l10n.fat,
                                        value: morning
                                            ? (header.ownBmcFat ?? '-')
                                            : (header.ownBmcFatE ?? '-'),
                                      ),
                                      DbtValuePill(
                                        label: l10n.snf,
                                        value: morning
                                            ? (header.ownBmcSnf ?? '-')
                                            : (header.ownBmcSnfE ?? '-'),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                          _sectionTitle(l10n.localSale),
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                              child: DbtCentered(
                                child: _MetricCard(
                                  title: l10n.saleQty,
                                  icon: Icons.storefront_outlined,
                                  color: const Color(0xFFF57C00),
                                  pills: [
                                    DbtValuePill(
                                      label: l10n.morning,
                                      value: header.ownBmcLooseSaleQty ?? '-',
                                    ),
                                    DbtValuePill(
                                      label: l10n.evening,
                                      value: header.ownBmcLooseSaleQtyE ?? '-',
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                        if (data != null && data.trips.isNotEmpty) ...[
                          _sectionTitle(
                            'BMC Collection',
                            count: '${data.trips.length}',
                          ),
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                            sliver: SliverList.separated(
                              itemCount: data.trips.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                return DbtCentered(
                                  child: _TripCard(
                                    l10n: l10n,
                                    trip: data.trips[index],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                        if (data != null && data.dcsRows.isNotEmpty) ...[
                          _sectionTitle(
                            'DCS Collection',
                            count: '${data.dcsRows.length}',
                          ),
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                            sliver: SliverList.separated(
                              itemCount: data.dcsRows.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (context, index) {
                                return DbtCentered(
                                  child: _DcsCard(row: data.dcsRows[index]),
                                );
                              },
                            ),
                          ),
                        ],
                      ],
                      const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.search,
            icon: Icons.search_rounded,
            onPressed: state.isBusy ? null : controller.load,
          ),
        ),
      ),
    );
  }
}

Widget _sectionTitle(String title, {String? count}) {
  return SliverToBoxAdapter(
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: DbtCentered(
        child: DbtSectionTitle(title: title, count: count),
      ),
    ),
  );
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.pills,
    this.remarks,
    this.remarksLabel,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<Widget> pills;
  final String? remarks;
  final String? remarksLabel;

  @override
  Widget build(BuildContext context) {
    final note = (remarks ?? '').trim();
    return DbtRecordCard(
      icon: icon,
      color: color,
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(title),
          if (note.isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(
              icon: Icons.notes_outlined,
              text: '$remarksLabel: $note',
            ),
          ],
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: pills),
        ],
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  const _TripCard({required this.l10n, required this.trip});

  final AppLocalizations l10n;
  final BmcTruckTrip trip;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.local_shipping_outlined,
      color: const Color(0xFF7E57C2),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(
            '${l10n.trip} ${trip.tripNo ?? '-'} · ${l10n.route} ${trip.routeCode ?? '-'}',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.gaze, value: trip.gazeReading ?? '-'),
              DbtValuePill(label: l10n.qty, value: trip.qty ?? '-'),
              DbtValuePill(label: l10n.fat, value: trip.fat ?? '-'),
              DbtValuePill(label: l10n.snf, value: trip.snf ?? '-'),
              DbtValuePill(label: l10n.temp, value: trip.temp ?? '-'),
              DbtValuePill(label: l10n.sample, value: trip.sampleNo ?? '-'),
            ],
          ),
        ],
      ),
    );
  }
}

class _DcsCard extends StatelessWidget {
  const _DcsCard({required this.row});

  final BmcTruckDcs row;

  String _shift(AppLocalizations l10n) {
    final s = (row.shift ?? '').toUpperCase();
    if (s == 'M') return l10n.morning;
    if (s == 'E') return l10n.evening;
    return row.shift ?? '-';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = (row.vlcName ?? '').trim();
    return DbtRecordCard(
      icon: Icons.storefront_outlined,
      color: const Color(0xFF43A047),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle('${_shift(l10n)} · ${row.vlcCodeUploader ?? '-'}'),
          if (name.isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.apartment_outlined, text: name),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.qty, value: row.qty ?? '-'),
              DbtValuePill(label: l10n.fat, value: row.fat ?? '-'),
              DbtValuePill(label: l10n.snf, value: row.snf ?? '-'),
            ],
          ),
        ],
      ),
    );
  }
}

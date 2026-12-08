import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/transporter_bmc_report_models.dart';
import '../providers/transporter_bmc_report_providers.dart';
import '../utils/transporter_bmc_report_exporter.dart';

class TransporterBmcReportScreen extends ConsumerWidget {
  const TransporterBmcReportScreen({super.key});

  Future<void> _pickDate(
    BuildContext context,
    TransporterBmcReportController controller,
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

  Future<void> _pickRoute(
    BuildContext context,
    TransporterBmcReportController controller,
    TransporterBmcReportState state,
    List<String> routeNames,
  ) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.route,
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: state.selectedRouteName,
      icon: Icons.alt_route_outlined,
      options: [
        for (final name in routeNames)
          DbtPickerOption(value: name, title: name),
      ],
    );
    if (picked != null) await controller.selectRoute(picked);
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
    TransporterBmcReportState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await TransporterBmcReportExporter.shareCsv(
        l10n: l10n,
        date: state.date ?? '',
        route: state.selectedRouteName ?? '',
        userCode: prefs.getString(StorageKeys.prefAppUserCode),
        rows: state.rows,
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
    TransporterBmcReportState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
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
      await TransporterBmcReportExporter.sharePdf(
        l10n: l10n,
        date: state.date ?? '',
        route: state.selectedRouteName ?? '',
        userCode: prefs.getString(StorageKeys.prefAppUserCode),
        rows: state.rows,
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
    TransporterBmcReportState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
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
      await TransporterBmcReportExporter.shareExcel(
        l10n: l10n,
        date: state.date ?? '',
        route: state.selectedRouteName ?? '',
        userCode: prefs.getString(StorageKeys.prefAppUserCode),
        rows: state.rows,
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
    TransporterBmcReportState state,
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
    final state = ref.watch(transporterBmcReportControllerProvider);
    final controller = ref.read(
      transporterBmcReportControllerProvider.notifier,
    );

    ref.listen<TransporterBmcReportState>(
      transporterBmcReportControllerProvider,
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
      },
    );

    final routeNames = state.routes
        .map((r) => r.name ?? '')
        .where((n) => n.isNotEmpty)
        .toList();
    final showTotal = state.rows.length > 1;
    final trips = showTotal
        ? state.rows.sublist(0, state.rows.length - 1)
        : state.rows;
    final total = showTotal ? state.rows.last : null;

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
              title: l10n.menuTransportReport,
              subtitle: state.selectedRouteName,
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.rows.isNotEmpty,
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
                  isLoading: state.isLoading || state.isBusy,
                  child: CustomScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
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
                                  child: Column(
                                    children: [
                                      DbtFieldTile(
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
                                      const SizedBox(height: 12),
                                      DbtFieldLabel(l10n.route),
                                      DbtSelectorTile(
                                        selected:
                                            state.selectedRouteName != null,
                                        title: state.selectedRouteName ?? '',
                                        placeholder: l10n.select,
                                        icon: Icons.alt_route_outlined,
                                        placeholderIcon:
                                            Icons.alt_route_outlined,
                                        onTap: () => _pickRoute(
                                          context,
                                          controller,
                                          state,
                                          routeNames,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (state.rows.isEmpty &&
                          state.hasLoaded &&
                          !state.isBusy)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noRecordFound),
                        )
                      else if (trips.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${trips.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: trips.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              return DbtCentered(
                                child: _TripCard(l10n: l10n, row: trips[index]),
                              );
                            },
                          ),
                        ),
                        if (total != null)
                          SliverToBoxAdapter(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                              child: DbtCentered(
                                child: _TotalCard(l10n: l10n, row: total),
                              ),
                            ),
                          ),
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
            onPressed: state.isBusy || state.selectedRouteName == null
                ? null
                : controller.loadTrips,
          ),
        ),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  const _TripCard({required this.l10n, required this.row});

  final AppLocalizations l10n;
  final TransporterTripRow row;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.local_shipping_outlined,
      color: const Color(0xFF1E88E5),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(
            '${l10n.trip} ${row.tripNo ?? '-'} · ${row.mccName ?? '-'}',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: 'BMC', value: row.mccCodeUploader ?? '-'),
              DbtValuePill(label: 'Seal', value: row.lastBmcSealNo ?? '-'),
              DbtValuePill(label: 'Arr', value: row.arriveTime ?? '-'),
              DbtValuePill(label: 'Disp', value: row.dispatchTime ?? '-'),
              DbtValuePill(label: l10n.gaze, value: row.gazeReading ?? '-'),
              DbtValuePill(label: l10n.sample, value: row.sampleNo ?? '-'),
              DbtValuePill(label: l10n.qty, value: row.qty ?? '-'),
            ],
          ),
        ],
      ),
    );
  }
}

class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.l10n, required this.row});

  final AppLocalizations l10n;
  final TransporterTripRow row;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.functions_outlined,
      color: const Color(0xFF0067BD),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle('${l10n.total} · ${l10n.qty}: ${row.qty ?? '-'}'),
          const SizedBox(height: 4),
          DbtRecordDetail(
            icon: Icons.storefront_outlined,
            text: 'BMC: ${row.mccCodeUploader ?? '-'}',
          ),
        ],
      ),
    );
  }
}

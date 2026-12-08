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
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/tanker_testing_models.dart';
import '../providers/tanker_testing_providers.dart';
import '../utils/tanker_testing_exporter.dart';

class TankerTestingScreen extends ConsumerWidget {
  const TankerTestingScreen({super.key});

  Future<void> _pickDate(
    BuildContext context, {
    required String? current,
    required ValueChanged<DateTime> onPicked,
  }) async {
    final initial = AppDateUtils.tryParseApi(current) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 5),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) onPicked(picked);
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
    TankerTestingState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await TankerTestingExporter.shareCsv(
        l10n: l10n,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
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
    TankerTestingState state,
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
      await TankerTestingExporter.sharePdf(
        l10n: l10n,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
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
    TankerTestingState state,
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
      await TankerTestingExporter.shareExcel(
        l10n: l10n,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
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
    TankerTestingState state,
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

  String _orNa(String? value) {
    final v = value?.trim() ?? '';
    return v.isEmpty ? 'N/A' : v;
  }

  void _pickToDate(
    BuildContext context,
    TankerTestingState state,
    TankerTestingController controller,
  ) {
    final l10n = AppLocalizations.of(context);
    if ((state.fromDate ?? '').isEmpty) {
      context.showSnackBar(l10n.pleaseSelectFromDate, isError: true);
      return;
    }
    _pickDate(context, current: state.toDate, onPicked: controller.setToDate);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(tankerTestingControllerProvider);
    final controller = ref.read(tankerTestingControllerProvider.notifier);

    ref.listen<TankerTestingState>(tankerTestingControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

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
              title: l10n.menuTankerTesting,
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
                  isLoading: state.isLoading,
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
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: DbtFieldTile(
                                          icon: Icons.calendar_month_outlined,
                                          label: l10n.fromDate,
                                          value: state.fromDate,
                                          placeholder: l10n.select,
                                          onTap: () => _pickDate(
                                            context,
                                            current: state.fromDate,
                                            onPicked: controller.setFromDate,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: DbtFieldTile(
                                          icon: Icons.event_available_outlined,
                                          label: l10n.toDate,
                                          value: state.toDate,
                                          placeholder: l10n.select,
                                          onTap: () => _pickToDate(
                                            context,
                                            state,
                                            controller,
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
                      ),
                      if (state.hasLoaded &&
                          state.rows.isEmpty &&
                          !state.isLoading)
                        SliverFillRemaining(
                          hasScrollBody: false,
                          child: DbtEmptyState(message: l10n.noRecordFound),
                        )
                      else if (state.rows.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${state.rows.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.rows.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final row = state.rows[index];
                              return DbtCentered(
                                child: _TankerCard(
                                  row: row,
                                  l10n: l10n,
                                  fat: _orNa(row.fat),
                                  snf: _orNa(row.snf),
                                  reFat: _orNa(row.retestingFat),
                                  reSnf: _orNa(row.retestingSnf),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      SliverPadding(
                        padding: EdgeInsets.only(
                          bottom: 20 + MediaQuery.paddingOf(context).bottom,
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
    );
  }
}

class _TankerCard extends StatelessWidget {
  const _TankerCard({
    required this.row,
    required this.l10n,
    required this.fat,
    required this.snf,
    required this.reFat,
    required this.reSnf,
  });

  final TankerTestingRow row;
  final AppLocalizations l10n;
  final String fat;
  final String snf;
  final String reFat;
  final String reSnf;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.local_shipping_outlined,
      color: const Color(0xFF00897B),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle('${row.documentDate ?? '—'} · ${row.tankerNo ?? '—'}'),
          const SizedBox(height: 4),
          DbtRecordDetail(
            icon: Icons.alt_route_outlined,
            text: '${l10n.trip} ${row.tripNo ?? '—'} · ${row.routeName ?? '—'}',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.temp, value: row.temp ?? '—'),
              DbtValuePill(label: l10n.fat, value: fat),
              DbtValuePill(label: l10n.snf, value: snf),
              DbtValuePill(label: 'Re FAT', value: reFat),
              DbtValuePill(label: 'Re SNF', value: reSnf),
            ],
          ),
        ],
      ),
    );
  }
}

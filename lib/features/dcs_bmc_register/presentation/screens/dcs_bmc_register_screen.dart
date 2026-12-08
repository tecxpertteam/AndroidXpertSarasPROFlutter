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
import '../../data/models/dcs_bmc_register_models.dart';
import '../providers/dcs_bmc_register_providers.dart';
import '../utils/dcs_bmc_register_exporter.dart';

class DcsBmcRegisterScreen extends ConsumerWidget {
  const DcsBmcRegisterScreen({super.key});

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
    DcsBmcRegisterState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!state.hasRows) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await DcsBmcRegisterExporter.shareCsv(
        l10n: l10n,
        mccName: prefs.mccName,
        mccCode: _mccCode(ref),
        state: state,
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
    DcsBmcRegisterState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!state.hasRows) {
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
      await DcsBmcRegisterExporter.sharePdf(
        l10n: l10n,
        mccName: prefs.mccName,
        mccCode: _mccCode(ref),
        state: state,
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
    DcsBmcRegisterState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (!state.hasRows) {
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
      await DcsBmcRegisterExporter.shareExcel(
        l10n: l10n,
        mccName: prefs.mccName,
        mccCode: _mccCode(ref),
        state: state,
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
    DcsBmcRegisterState state,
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

  String _shift(String? shift, AppLocalizations l10n) {
    final s = (shift ?? '').toUpperCase();
    if (s == 'M') return l10n.morning;
    if (s == 'E') return l10n.evening;
    return shift ?? '-';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsBmcRegisterControllerProvider);
    final controller = ref.read(dcsBmcRegisterControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);
    final mccLabel = prefs.mccCodeVlcUploader.isNotEmpty
        ? prefs.mccCodeVlcUploader
        : prefs.mccCode;

    ref.listen<DcsBmcRegisterState>(dcsBmcRegisterControllerProvider, (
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
              title: l10n.menuDcsBmcRegister,
              subtitle: '${prefs.mccName} [$mccLabel]',
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.hasRows,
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
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: DbtFieldTile(
                                              icon:
                                                  Icons.calendar_month_outlined,
                                              label: l10n.fromLabel,
                                              value: state.fromDate,
                                              placeholder: l10n.select,
                                              onTap: () => _pickDate(
                                                context,
                                                current: state.fromDate,
                                                onPicked:
                                                    controller.setFromDate,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Expanded(
                                            child: DbtFieldTile(
                                              icon: Icons
                                                  .event_available_outlined,
                                              label: l10n.toLabel,
                                              value: state.toDate,
                                              placeholder: l10n.select,
                                              onTap: () => _pickDate(
                                                context,
                                                current: state.toDate,
                                                onPicked: controller.setToDate,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      DbtFieldLabel(l10n.reportType),
                                      DbtSegmentedChoice(
                                        selected: state.reportType?.name ?? '',
                                        onSelected: (value) {
                                          controller.selectType(
                                            DcsBmcReportType.values.byName(
                                              value,
                                            ),
                                          );
                                        },
                                        options: [
                                          for (final type
                                              in DcsBmcReportType.values)
                                            DbtChoice(
                                              value: type.name,
                                              label: type.label,
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      ..._resultSlivers(context, l10n, state),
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
            onPressed: state.isBusy || state.reportType == null
                ? null
                : controller.load,
          ),
        ),
      ),
    );
  }

  List<Widget> _resultSlivers(
    BuildContext context,
    AppLocalizations l10n,
    DcsBmcRegisterState state,
  ) {
    if (!state.hasRows) {
      if (state.isBusy) return const [SliverToBoxAdapter(child: SizedBox())];
      return [
        SliverFillRemaining(
          hasScrollBody: false,
          child: DbtEmptyState(
            message: state.hasLoaded
                ? l10n.noRecordFound
                : l10n.selectReportType,
          ),
        ),
      ];
    }

    final rows = switch (state.reportType) {
      DcsBmcReportType.dcs => state.dcsRows.length,
      DcsBmcReportType.dispatch => state.tripRows.length,
      DcsBmcReportType.qcReport => state.qcRows.length,
      DcsBmcReportType.ownBmcFatSnf => state.ownRows.length,
      null => 0,
    };

    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          child: DbtCentered(
            child: DbtSectionTitle(title: l10n.records, count: '$rows'),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        sliver: SliverList.separated(
          itemCount: rows,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) =>
              DbtCentered(child: _cardAt(l10n, state, index)),
        ),
      ),
    ];
  }

  Widget _cardAt(AppLocalizations l10n, DcsBmcRegisterState state, int index) {
    switch (state.reportType) {
      case DcsBmcReportType.dcs:
        final row = state.dcsRows[index];
        return _RegisterCard(
          icon: Icons.storefront_outlined,
          color: index == state.dcsRows.length - 1
              ? const Color(0xFF0067BD)
              : const Color(0xFF1E88E5),
          title:
              '${row.sno ?? ''} · ${row.date ?? ''} · ${_shift(row.shift, l10n)}',
          detail: '${l10n.dcs}: ${row.vlcCodeUploader ?? '-'}',
          pills: [
            DbtValuePill(label: l10n.qty, value: row.qty ?? '-'),
            DbtValuePill(label: l10n.fat, value: '${row.fat ?? '-'}%'),
            DbtValuePill(label: l10n.fatKg, value: '${row.fatKg ?? '-'} kg'),
            DbtValuePill(label: l10n.snf, value: '${row.snf ?? '-'}%'),
            DbtValuePill(label: l10n.snfKg, value: '${row.snfKg ?? '-'} kg'),
          ],
        );
      case DcsBmcReportType.dispatch:
        final row = state.tripRows[index];
        return _RegisterCard(
          icon: Icons.local_shipping_outlined,
          color: const Color(0xFF7E57C2),
          title:
              '${row.sno ?? ''} · ${row.date ?? ''} · ${row.routeName ?? ''}',
          pills: [
            DbtValuePill(label: 'Tanker', value: row.vehicleNo ?? '-'),
            DbtValuePill(label: l10n.trip, value: row.tripNo ?? '-'),
            DbtValuePill(label: l10n.sample, value: row.sampleNo ?? '-'),
            DbtValuePill(label: l10n.gaze, value: row.gazeReading ?? '-'),
            DbtValuePill(label: l10n.qty, value: row.qty ?? '-'),
            DbtValuePill(label: l10n.temp, value: row.temp ?? '-'),
          ],
        );
      case DcsBmcReportType.qcReport:
        final row = state.qcRows[index];
        return _RegisterCard(
          icon: Icons.science_outlined,
          color: const Color(0xFFF57C00),
          title: '${row.documentDate ?? ''} · ${row.tankerNo ?? ''}',
          detail: '${l10n.sample}: ${row.sampleNo ?? '-'}',
          pills: [
            DbtValuePill(
              label: l10n.fat,
              value: '${row.originalFat ?? '-'} / R ${row.retestingFat ?? '-'}',
            ),
            DbtValuePill(
              label: l10n.snf,
              value: '${row.originalSnf ?? '-'} / R ${row.retestingSnf ?? '-'}',
            ),
            DbtValuePill(label: 'CLR(R)', value: row.retestingClr ?? '-'),
          ],
        );
      case DcsBmcReportType.ownBmcFatSnf:
        final row = state.ownRows[index];
        return _RegisterCard(
          icon: Icons.water_drop_outlined,
          color: const Color(0xFF00A99D),
          title: '${row.docDate ?? ''} · ${_shift(row.shift, l10n)}',
          pills: [
            DbtValuePill(label: l10n.qty, value: row.qty ?? '-'),
            DbtValuePill(label: l10n.fat, value: row.fatPer ?? '-'),
            DbtValuePill(label: l10n.snf, value: row.snfPer ?? '-'),
            DbtValuePill(label: l10n.clr, value: row.clr ?? '-'),
          ],
        );
      case null:
        return const SizedBox.shrink();
    }
  }
}

class _RegisterCard extends StatelessWidget {
  const _RegisterCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.pills,
    this.detail,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String? detail;
  final List<Widget> pills;

  @override
  Widget build(BuildContext context) {
    final line = (detail ?? '').trim();
    return DbtRecordCard(
      icon: icon,
      color: color,
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(title),
          if (line.isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.tag_outlined, text: line),
          ],
          const SizedBox(height: 8),
          Wrap(spacing: 8, runSpacing: 8, children: pills),
        ],
      ),
    );
  }
}

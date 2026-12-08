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
import '../../data/models/dcs_demand_models.dart';
import '../providers/dcs_demand_providers.dart';
import '../utils/dcs_demand_exporter.dart';

class DcsApprovedDemandScreen extends ConsumerWidget {
  const DcsApprovedDemandScreen({super.key});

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

  Future<void> _exportCsv(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(dcsApprovedDemandControllerProvider);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await DcsDemandExporter.shareApprovedCsv(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        rows: state.rows,
      );
    } catch (e) {
      if (context.mounted) {
        context.showSnackBar('${l10n.unableToExport}: $e', isError: true);
      }
    }
  }

  Future<void> _exportPdf(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(dcsApprovedDemandControllerProvider);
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
      await DcsDemandExporter.shareApprovedPdf(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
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

  Future<void> _exportExcel(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(dcsApprovedDemandControllerProvider);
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
      await DcsDemandExporter.shareApprovedExcel(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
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

  void _onMenuSelected(BuildContext context, WidgetRef ref, String value) {
    switch (value) {
      case 'pdf':
        _exportPdf(context, ref);
      case 'excel':
        _exportExcel(context, ref);
      case 'csv':
        _exportCsv(context, ref);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsApprovedDemandControllerProvider);
    final controller = ref.read(dcsApprovedDemandControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<DcsApprovedDemandState>(dcsApprovedDemandControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final showEmpty = state.rows.isEmpty && !state.isLoading && !state.isBusy;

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
              title: l10n.menuDcsApprovedDemand,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.rows.isNotEmpty,
                  onSelected: (value) => _onMenuSelected(context, ref, value),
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
                                          label: l10n.fromLabel,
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
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (showEmpty)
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
                              return DbtCentered(
                                child: _ApprovedCard(
                                  row: state.rows[index],
                                  l10n: l10n,
                                ),
                              );
                            },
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
      ),
    );
  }
}

class _ApprovedCard extends StatelessWidget {
  const _ApprovedCard({required this.row, required this.l10n});

  final DcsApprovedDemandRow row;
  final AppLocalizations l10n;

  String _text(dynamic value) => value == null ? '' : '$value';

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.assignment_turned_in_outlined,
      color: const Color(0xFF43A047),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(
            '${row.docDate ?? ''} · ${row.itemDescription ?? row.itemCode ?? ''}',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.uom, value: row.uom ?? ''),
              DbtValuePill(label: l10n.qty, value: _text(row.qty)),
              DbtValuePill(label: 'Approved', value: _text(row.approveQty)),
              DbtValuePill(label: l10n.rate, value: _text(row.rate)),
              DbtValuePill(label: l10n.amount, value: _text(row.amount)),
            ],
          ),
        ],
      ),
    );
  }
}

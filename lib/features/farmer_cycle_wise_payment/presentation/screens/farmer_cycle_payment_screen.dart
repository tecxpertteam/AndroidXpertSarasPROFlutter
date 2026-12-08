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
import '../../data/models/farmer_cycle_payment_models.dart';
import '../providers/farmer_cycle_payment_providers.dart';
import '../utils/farmer_cycle_payment_exporter.dart';

class FarmerCyclePaymentScreen extends ConsumerWidget {
  const FarmerCyclePaymentScreen({super.key});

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
    FarmerCyclePaymentState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await FarmerCyclePaymentExporter.shareCsv(
        l10n: l10n,
        mpCode: prefs.mpCode,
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

  Future<void> _exportPdf(
    BuildContext context,
    WidgetRef ref,
    FarmerCyclePaymentState state,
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
      await FarmerCyclePaymentExporter.sharePdf(
        l10n: l10n,
        mpCode: prefs.mpCode,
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

  Future<void> _exportExcel(
    BuildContext context,
    WidgetRef ref,
    FarmerCyclePaymentState state,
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
      await FarmerCyclePaymentExporter.shareExcel(
        l10n: l10n,
        mpCode: prefs.mpCode,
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

  void _onMenuSelected(
    BuildContext context,
    WidgetRef ref,
    FarmerCyclePaymentState state,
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

  String _or(String? value, String fallback) =>
      (value == null || value.isEmpty) ? fallback : value;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(farmerCyclePaymentControllerProvider);
    final controller = ref.read(farmerCyclePaymentControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<FarmerCyclePaymentState>(farmerCyclePaymentControllerProvider, (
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
              title: l10n.menuFarmerCycleWisePayment,
              subtitle: 'MP: ${prefs.mpCode}',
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
                      if (state.rows.isEmpty &&
                          state.hasLoaded &&
                          !state.isBusy)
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
                                child: _CycleCard(
                                  row: state.rows[index],
                                  l10n: l10n,
                                  or: _or,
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

class _CycleCard extends StatelessWidget {
  const _CycleCard({required this.row, required this.l10n, required this.or});

  final FarmerCyclePaymentRow row;
  final AppLocalizations l10n;
  final String Function(String?, String) or;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.payments_outlined,
      color: const Color(0xFF00897B),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(or(row.farmerCode, 'N/A')),
          const SizedBox(height: 4),
          DbtRecordDetail(
            icon: Icons.date_range_outlined,
            text: 'Cycle: ${or(row.cycleWise, 'N/A')}',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.qty, value: or(row.qty, '0.0')),
              DbtValuePill(
                label: l10n.fat,
                value: '${or(row.avgFatPer, '0.0')}%',
              ),
              DbtValuePill(
                label: l10n.snf,
                value: '${or(row.avgSnfPer, '0.0')}%',
              ),
              DbtValuePill(label: l10n.amount, value: or(row.amount, '0.0')),
            ],
          ),
        ],
      ),
    );
  }
}

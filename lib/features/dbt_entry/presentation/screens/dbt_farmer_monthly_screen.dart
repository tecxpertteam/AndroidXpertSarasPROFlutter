import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_register_models.dart';
import '../providers/dbt_monthly_providers.dart';
import '../utils/dbt_register_exporter.dart';
import '../widgets/dbt_entry_chrome.dart';
import '../widgets/dbt_entry_form_widgets.dart';
import '../widgets/dbt_record_widgets.dart';
import '../widgets/dbt_register_filters.dart';

class DbtFarmerMonthlyScreen extends ConsumerWidget {
  const DbtFarmerMonthlyScreen({super.key, required this.args, this.title});

  final DbtMonthlyArgs args;

  /// Native `DbtApproveReportActivity` reuses the same monthly list layout.
  /// When null, defaults to [AppLocalizations.dbtFarmerMonthly].
  final String? title;

  /// Whether the To date may be picked; says why when it may not.
  bool _canPickTo(BuildContext context, DbtMonthlyState state) {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      context.showSnackBar(
        AppLocalizations.of(context).selectFromDateFirst,
        isError: true,
      );
      return false;
    }
    return true;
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

  String _reportTitle(AppLocalizations l10n) => title ?? l10n.dbtFarmerMonthly;

  Future<void> _exportCsv(BuildContext context, DbtMonthlyState state) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    try {
      await DbtRegisterExporter.shareMonthlyCsv(
        l10n: l10n,
        vlcName: args.vlcName,
        vlcCode: args.vlcCode,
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

  Future<void> _exportPdf(BuildContext context, DbtMonthlyState state) async {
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
    try {
      await DbtRegisterExporter.shareMonthlyPdf(
        l10n: l10n,
        reportTitle: _reportTitle(l10n),
        vlcName: args.vlcName,
        vlcCode: args.vlcCode,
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

  Future<void> _exportExcel(BuildContext context, DbtMonthlyState state) async {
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
    try {
      await DbtRegisterExporter.shareMonthlyExcel(
        l10n: l10n,
        reportTitle: _reportTitle(l10n),
        vlcName: args.vlcName,
        vlcCode: args.vlcCode,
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

  /// What to show in place of the list while there are no rows.
  String _emptyMessage(AppLocalizations l10n, DbtMonthlyState state) {
    if (state.fromDate == null) return l10n.selectFromDateToLoadReport;
    // The To date is picked by hand when the payment cycle can be skipped.
    if (state.toDate == null && state.canSkipCycle) {
      return l10n.pleaseSelectToDate;
    }
    return l10n.noRecordFound;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dbtMonthlyControllerProvider(args));
    final controller = ref.read(dbtMonthlyControllerProvider(args).notifier);

    ref.listen<DbtMonthlyState>(dbtMonthlyControllerProvider(args), (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    // White status-bar icons over the blue header, as on the dashboard.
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
              title: _reportTitle(l10n),
              subtitle: '${args.vlcName} [${args.vlcCode}]',
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.rows.isNotEmpty,
                  onSelected: (value) {
                    switch (value) {
                      case 'pdf':
                        _exportPdf(context, state);
                      case 'excel':
                        _exportExcel(context, state);
                      case 'csv':
                        _exportCsv(context, state);
                    }
                  },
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
              // Status-bar inset is already applied by the header.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: _buildBody(context, l10n, state, controller),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    DbtMonthlyState state,
    DbtMonthlyController controller,
  ) {
    return CustomScrollView(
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
                    child: DbtDateRangeRow(
                      fromDate: state.fromDate,
                      toDate: state.toDate,
                      onFromPicked: controller.selectFromDate,
                      onToPicked: controller.selectToDate,
                      canPickTo: () => _canPickTo(context, state),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.rows.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            // Nothing is shown while the report is still loading.
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(message: _emptyMessage(l10n, state)),
          )
        else ...[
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
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) => DbtCentered(
                child: _MonthCard(item: state.rows[index]),
              ),
            ),
          ),
        ],
        // Clears the gesture bar at the bottom of the screen.
        SliverPadding(
          padding: EdgeInsets.only(
            bottom: 20 + MediaQuery.paddingOf(context).bottom,
          ),
        ),
      ],
    );
  }
}

/// One month of a farmer: status, qty and amount.
class _MonthCard extends StatelessWidget {
  const _MonthCard({required this.item});

  final DbtMonthlyItem item;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final approved = item.status?.toLowerCase() == 'approve';

    return DbtRecordCard(
      icon: Icons.calendar_month_outlined,
      color: const Color(0xFF1E88E5),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: DbtRecordTitle(item.month ?? 'N/A')),
              const SizedBox(width: 8),
              DbtStatusChip(label: item.status ?? 'N/A', positive: approved),
            ],
          ),
          const SizedBox(height: 4),
          DbtRecordDetail(
            icon: Icons.badge_outlined,
            text: item.farmerCode ?? 'N/A',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              DbtValuePill(label: l10n.qty, value: item.qty ?? '0.00'),
              DbtValuePill(
                label: l10n.amount,
                value: '₹${item.amount ?? '0.00'}',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

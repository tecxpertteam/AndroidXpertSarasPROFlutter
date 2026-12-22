import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_register_filters.dart';
import '../../data/models/dcs_demand_models.dart';
import '../providers/dcs_demand_providers.dart';
import '../utils/dcs_demand_exporter.dart';

class DcsDemandListScreen extends ConsumerWidget {
  const DcsDemandListScreen({super.key});

  Future<void> _openForm(
    BuildContext context,
    WidgetRef ref, {
    required DcsDemandFormArgs args,
  }) async {
    await context.pushNamed(RouteNames.dcsDemandForm, extra: args);
    if (context.mounted) {
      await ref.read(dcsDemandListControllerProvider.notifier).loadReport();
    }
  }

  /// Opens the row for editing, unless it has no status yet.
  void _openRow(BuildContext context, WidgetRef ref, DcsDemandRow row) {
    final status = '${row.status ?? ''}';
    if (status.isEmpty || status == 'N/A') {
      context.showSnackBar(
        AppLocalizations.of(context).noStatusFound,
        isError: true,
      );
      return;
    }
    _openForm(
      context,
      ref,
      args: DcsDemandFormArgs(
        status: status,
        itemCode: row.itemCode ?? '',
        rate: '${row.rate ?? ''}',
        qty: '${row.qty ?? ''}',
        amt: '${row.amount ?? ''}',
        uom: row.uom ?? '',
        priceCode: '${row.priceCode ?? ''}',
        pkId: '${row.pkId ?? ''}',
      ),
    );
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
    final state = ref.read(dcsDemandListControllerProvider);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await DcsDemandExporter.shareDemandCsv(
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
    final state = ref.read(dcsDemandListControllerProvider);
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
      await DcsDemandExporter.shareDemandPdf(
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
    final state = ref.read(dcsDemandListControllerProvider);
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
      await DcsDemandExporter.shareDemandExcel(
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsDemandListControllerProvider);
    final controller = ref.read(dcsDemandListControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<DcsDemandListState>(dcsDemandListControllerProvider, (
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
              title: l10n.menuDcsDemand,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.rows.isNotEmpty,
                  onSelected: (value) {
                    switch (value) {
                      case 'pdf':
                        _exportPdf(context, ref);
                      case 'excel':
                        _exportExcel(context, ref);
                      case 'csv':
                        _exportCsv(context, ref);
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
                DbtHeaderAction(
                  icon: Icons.add_rounded,
                  tooltip: l10n.add,
                  onPressed: () =>
                      _openForm(context, ref, args: const DcsDemandFormArgs()),
                ),
              ],
            ),
            Expanded(
              // Status-bar inset is already applied by the header.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? const DbtLoadingBody()
                    : LoadingOverlay(
                        isLoading: state.isBusy,
                        child: _buildBody(
                          context,
                          ref,
                          l10n,
                          state,
                          controller,
                        ),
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
    WidgetRef ref,
    AppLocalizations l10n,
    DcsDemandListState state,
    DcsDemandListController controller,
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
                    // Picking a date reloads the list straight away.
                    child: DbtDateRangeRow(
                      fromDate: state.fromDate,
                      toDate: state.toDate,
                      onFromPicked: controller.setFromDate,
                      onToPicked: controller.setToDate,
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
            // Nothing is shown while the list is still loading.
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(message: l10n.noRecordFound),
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
              itemBuilder: (context, index) {
                final row = state.rows[index];
                return DbtCentered(
                  child: _DemandCard(
                    row: row,
                    onTap: () => _openRow(context, ref, row),
                  ),
                );
              },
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

/// One demand line: item, date, status, quantity, rate and amount.
class _DemandCard extends StatelessWidget {
  const _DemandCard({required this.row, required this.onTap});

  final DcsDemandRow row;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return DbtRecordCard(
      icon: Icons.request_quote_outlined,
      color: const Color(0xFFF57C00),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(row.itemDescription ?? row.itemCode ?? ''),
          const SizedBox(height: 6),
          DbtRecordFooter(
            children: [
              DbtRecordDetail(
                icon: Icons.calendar_today_outlined,
                text: row.docDate ?? '',
                shrink: true,
              ),
              if (row.status != null)
                DbtRecordDetail(
                  icon: Icons.flag_outlined,
                  text: '${l10n.status}: ${row.status}',
                  shrink: true,
                ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              DbtValuePill(
                label: l10n.qty,
                value: '${row.qty ?? ''} ${row.uom ?? ''}'.trim(),
              ),
              if (row.approveQty != null)
                DbtValuePill(
                  label: l10n.approveQty,
                  value: '${row.approveQty}',
                ),
            ],
          ),
        ],
      ),
    );
  }
}

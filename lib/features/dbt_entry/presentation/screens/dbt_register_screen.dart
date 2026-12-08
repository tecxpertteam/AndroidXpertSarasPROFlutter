import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_register_models.dart';
import '../providers/dbt_monthly_providers.dart';
import '../providers/dbt_register_providers.dart';
import '../utils/dbt_register_exporter.dart';
import '../widgets/dbt_entry_chrome.dart';
import '../widgets/dbt_entry_form_widgets.dart';
import '../widgets/dbt_entry_summary_card.dart';
import '../widgets/dbt_record_widgets.dart';
import '../widgets/dbt_register_filters.dart';

class DbtRegisterScreen extends ConsumerWidget {
  const DbtRegisterScreen({super.key, required this.args});

  final DbtRegisterArgs args;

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

  Future<void> _exportCsv(BuildContext context, DbtRegisterState state) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    try {
      await DbtRegisterExporter.shareSummaryCsv(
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

  Future<void> _exportPdf(BuildContext context, DbtRegisterState state) async {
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
      await DbtRegisterExporter.shareSummaryPdf(
        l10n: l10n,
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

  Future<void> _exportExcel(
    BuildContext context,
    DbtRegisterState state,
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
    try {
      await DbtRegisterExporter.shareSummaryExcel(
        l10n: l10n,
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

  /// Whether the To date may be picked; says why when it may not.
  bool _canPickTo(BuildContext context, DbtRegisterState state) {
    if (state.fromDate == null || state.fromDate!.isEmpty) {
      context.showSnackBar(
        AppLocalizations.of(context).pleaseSelectFromDate,
        isError: true,
      );
      return false;
    }
    if (!state.canSkipCycle) {
      context.showSnackBar(
        AppLocalizations.of(context).notAllowedToUpdateDate,
        isError: true,
      );
      return false;
    }
    return true;
  }

  void _onMenuSelected(
    BuildContext context,
    DbtRegisterState state,
    String value,
  ) {
    switch (value) {
      case 'pdf':
        _exportPdf(context, state);
      case 'excel':
        _exportExcel(context, state);
      case 'csv':
        _exportCsv(context, state);
      case 'monthly':
        context.pushNamed(
          RouteNames.dbtFarmerMonthly,
          extra: DbtMonthlyArgs(
            vlcCode: args.vlcCode,
            vlcName: args.vlcName,
            mccCode: args.mccCode,
          ),
        );
    }
  }

  /// What to show in place of the list while there are no rows.
  String _emptyMessage(AppLocalizations l10n, DbtRegisterState state) {
    if (state.fromDate == null) return l10n.selectFromDateToLoadRegister;
    // The To date is picked by hand when the payment cycle can be skipped.
    if (state.toDate == null && state.canSkipCycle) {
      return l10n.pleaseSelectToDate;
    }
    return l10n.noRecordFound;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dbtRegisterControllerProvider(args));
    final controller = ref.read(dbtRegisterControllerProvider(args).notifier);
    final isAdmin = ref.watch(prefsServiceProvider).userAppType == 'A';

    ref.listen<DbtRegisterState>(dbtRegisterControllerProvider(args), (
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
              title: l10n.menuDbtRegister,
              subtitle: '${args.vlcName} [${args.vlcCode}]',
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  onSelected: (value) => _onMenuSelected(context, state, value),
                  items: [
                    PopupMenuItem(value: 'pdf', child: Text(l10n.exportPdf)),
                    PopupMenuItem(
                      value: 'excel',
                      child: Text(l10n.exportExcel),
                    ),
                    PopupMenuItem(value: 'csv', child: Text(l10n.exportCsv)),
                    PopupMenuItem(
                      value: 'monthly',
                      child: Text(l10n.farmerMonthlyReport),
                    ),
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
                  child: _buildBody(context, l10n, state, controller, isAdmin),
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
    DbtRegisterState state,
    DbtRegisterController controller,
    bool isAdmin,
  ) {
    // The server sends the totals as the last row.
    final total = state.rows.lastOrNull;
    final farmers = state.rows.isEmpty
        ? const <DbtSummaryRow>[]
        : state.rows.sublist(0, state.rows.length - 1);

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
        if (total == null)
          SliverFillRemaining(
            hasScrollBody: false,
            // Nothing is shown while the register is still loading.
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(message: _emptyMessage(l10n, state)),
          )
        else ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: DbtCentered(
                child: DbtEntrySummaryCard(
                  title: _nonEmpty(total.mpName),
                  badge: _nonEmpty(total.status),
                  farmers: '${farmers.length}',
                  qty: total.qty ?? '',
                  amount: total.amount ?? '',
                ),
              ),
            ),
          ),
          if (farmers.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: DbtCentered(
                  child: DbtSectionTitle(
                    title: l10n.records,
                    count: '${farmers.length}',
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              sliver: SliverList.separated(
                itemCount: farmers.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) => DbtCentered(
                  child: _FarmerCard(row: farmers[index], showDcs: isAdmin),
                ),
              ),
            ),
          ],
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

  /// Null for a missing or blank value.
  static String? _nonEmpty(String? value) {
    final text = (value ?? '').trim();
    return text.isEmpty ? null : text;
  }
}

/// One farmer of the register: name, code, status, qty and amount.
class _FarmerCard extends StatelessWidget {
  const _FarmerCard({required this.row, required this.showDcs});

  final DbtSummaryRow row;

  /// Admins see every society, so each row also names its DCS.
  final bool showDcs;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final green = theme.brightness == Brightness.dark
        ? const Color(0xFF81C784)
        : const Color(0xFF2E7D32);

    final code = (row.mpCodeVlcUploader ?? '').trim();
    final name = (row.mpName ?? '').trim();
    final dcsCode = (row.vlcCodeUploader ?? '').trim();
    final status = (row.status ?? '').trim();

    return DbtRecordCard(
      icon: Icons.person_outline_rounded,
      color: const Color(0xFF1E88E5),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(name.isEmpty ? code : name),
          if (code.isNotEmpty || (showDcs && dcsCode.isNotEmpty)) ...[
            const SizedBox(height: 4),
            Wrap(
              spacing: 14,
              runSpacing: 4,
              children: [
                if (code.isNotEmpty)
                  DbtRecordDetail(
                    icon: Icons.badge_outlined,
                    text: code,
                    shrink: true,
                  ),
                if (showDcs && dcsCode.isNotEmpty)
                  DbtRecordDetail(
                    icon: Icons.storefront_outlined,
                    text: '${l10n.dcs} $dcsCode',
                    shrink: true,
                  ),
              ],
            ),
          ],
          if (status.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              status,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(
                color: green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              DbtValuePill(label: l10n.qty, value: row.qty ?? ''),
              DbtValuePill(label: l10n.amount, value: '₹${row.amount ?? ''}'),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_register_filters.dart';
import '../../data/models/farmer_collection_models.dart';
import '../providers/farmer_collection_providers.dart';
import '../utils/farmer_collection_exporter.dart';

class FarmerCollectionReportScreen extends ConsumerWidget {
  const FarmerCollectionReportScreen({super.key});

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
    FarmerCollectionState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await FarmerCollectionExporter.shareCsv(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        showRateAmount: state.showRateAmount,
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
    FarmerCollectionState state,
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
      await FarmerCollectionExporter.sharePdf(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        showRateAmount: state.showRateAmount,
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
    FarmerCollectionState state,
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
      await FarmerCollectionExporter.shareExcel(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        showRateAmount: state.showRateAmount,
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
    FarmerCollectionState state,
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
    final state = ref.watch(farmerCollectionControllerProvider);
    final controller = ref.read(farmerCollectionControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<FarmerCollectionState>(farmerCollectionControllerProvider, (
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
              title: l10n.menuFarmerCollection,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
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
    FarmerCollectionState state,
    FarmerCollectionController controller,
  ) {
    // The server sends the totals as the last row.
    final total = state.rows.lastOrNull;
    final ledger = state.rows.isEmpty
        ? const <FarmerCollLedgerRow>[]
        : state.rows.sublist(0, state.rows.length - 1);

    // The ledger rows carry only the farmer code, so look the name up.
    final farmerNames = <String, String>{};
    for (final farmer in state.farmers) {
      final code = farmer.mpCode;
      if (code != null && code.isNotEmpty) {
        farmerNames[code] = (farmer.mpName ?? '').trim();
      }
    }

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
                    // Changing a date or the farmer reloads the list.
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DbtDateRangeRow(
                          fromDate: state.fromDate,
                          toDate: state.toDate,
                          onFromPicked: controller.setFromDate,
                          onToPicked: controller.setToDate,
                        ),
                        const SizedBox(height: 12),
                        DbtFarmerFilterTile(
                          farmers: state.farmers,
                          selectedCode: state.selectedMpUploaderCode.isEmpty
                              ? DbtFarmerFilterTile.allCode
                              : state.selectedMpUploaderCode,
                          onSelected: (code) => controller.selectFarmer(
                            code == DbtFarmerFilterTile.allCode ? '' : code,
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
        if (total == null)
          SliverFillRemaining(
            hasScrollBody: false,
            // Nothing is shown while the report is still loading.
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(message: l10n.noRecordFound),
          )
        else ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: DbtCentered(
                child: _TotalCard(total: total, showRate: state.showRateAmount),
              ),
            ),
          ),
          if (ledger.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                child: DbtCentered(
                  child: DbtSectionTitle(
                    title: l10n.records,
                    count: '${ledger.length}',
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              sliver: SliverList.separated(
                itemCount: ledger.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final row = ledger[index];
                  return DbtCentered(
                    child: _LedgerCard(
                      row: row,
                      farmerName: farmerNames[row.mpCode ?? ''],
                      showRate: state.showRateAmount,
                    ),
                  );
                },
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
}

/// Value pills for one ledger line. Blank values are left out.
List<Widget> _valuePills(
  AppLocalizations l10n,
  FarmerCollLedgerRow row,
  bool showRate,
) {
  final pairs = <(String, String)>[
    (l10n.qty, '${_fixed(row.qty)} ${row.uom ?? ''}'.trim()),
    (l10n.fatPercent, _suffixed(row.fatPct, '%')),
    (l10n.snfPercent, _suffixed(row.snfPct, '%')),
    if (showRate) ...[
      (l10n.amount, _suffixed(row.amount, '', prefix: '₹')),
      ('In.Rate', _suffixed(row.incentiveRate, '', prefix: '₹')),
      ('In.Amt', _suffixed(row.incentiveAmt, '', prefix: '₹')),
    ],
  ];
  return [
    for (final (label, value) in pairs)
      if (value.isNotEmpty) DbtValuePill(label: label, value: value),
  ];
}

/// Two decimals like the native app; blank stays blank.
String _fixed(String? value) {
  final number = double.tryParse((value ?? '').trim());
  if (number == null) return (value ?? '').trim();
  return number.toStringAsFixed(2);
}

String _suffixed(String? value, String suffix, {String prefix = ''}) {
  final text = _fixed(value);
  return text.isEmpty ? '' : '$prefix$text$suffix';
}

/// Totals of the whole report, from the server's last row.
class _TotalCard extends StatelessWidget {
  const _TotalCard({required this.total, required this.showRate});

  final FarmerCollLedgerRow total;
  final bool showRate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DbtCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.summary,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark
                  ? theme.colorScheme.onSurface
                  : AppColors.brandDarkBlue,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _valuePills(l10n, total, showRate),
          ),
        ],
      ),
    );
  }
}

/// One ledger line: date, shift, farmer and the figures for that delivery.
class _LedgerCard extends StatelessWidget {
  const _LedgerCard({
    required this.row,
    required this.farmerName,
    required this.showRate,
  });

  final FarmerCollLedgerRow row;
  final String? farmerName;
  final bool showRate;

  static String _shiftLabel(String? shift, AppLocalizations l10n) {
    final code = (shift ?? '').toUpperCase();
    if (code == 'M') return l10n.morning;
    if (code == 'E') return l10n.evening;
    return shift ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isMorning = (row.shift ?? '').toUpperCase() == 'M';
    final code = (row.mpCode ?? '').trim();
    final name = (farmerName ?? '').trim();

    return DbtRecordCard(
      icon: isMorning ? Icons.wb_sunny_outlined : Icons.nights_stay_outlined,
      color: isMorning ? const Color(0xFFF57C00) : const Color(0xFF5C6BC0),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(row.date ?? ''),
          const SizedBox(height: 4),
          DbtRecordDetail(
            icon: Icons.schedule_outlined,
            text: _shiftLabel(row.shift, l10n),
          ),
          if (code.isNotEmpty) ...[
            const SizedBox(height: 2),
            DbtRecordDetail(
              icon: Icons.person_outline_rounded,
              text: name.isEmpty ? code : '$name [$code]',
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: _valuePills(l10n, row, showRate),
          ),
        ],
      ),
    );
  }
}

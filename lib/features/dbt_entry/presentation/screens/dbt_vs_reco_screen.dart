import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/services/prefs_service.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/dbt_vs_reco_models.dart';
import '../providers/dbt_vs_reco_providers.dart';
import '../utils/dbt_vs_reco_exporter.dart';

class DbtVsRecoScreen extends ConsumerWidget {
  const DbtVsRecoScreen({super.key});

  Future<void> _pickFrom(
    BuildContext context,
    DbtVsRecoController controller,
  ) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) await controller.selectFromDate(picked);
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

  Future<void> _exportCsv(BuildContext context, DbtVsRecoState state) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    try {
      await DbtVsRecoExporter.shareCsv(
        l10n: l10n,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        zoneView: state.isZoneView,
        rows: state.rows,
      );
    } catch (e) {
      if (context.mounted) {
        context.showSnackBar('${l10n.unableToExport}: $e', isError: true);
      }
    }
  }

  Future<void> _exportPdf(BuildContext context, DbtVsRecoState state) async {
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
      await DbtVsRecoExporter.sharePdf(
        l10n: l10n,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        zoneView: state.isZoneView,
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

  Future<void> _exportExcel(BuildContext context, DbtVsRecoState state) async {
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
      await DbtVsRecoExporter.shareExcel(
        l10n: l10n,
        fromDate: state.fromDate ?? '',
        toDate: state.toDate ?? '',
        zoneView: state.isZoneView,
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
    DbtVsRecoState state,
    String value,
  ) {
    switch (value) {
      case 'pdf':
        _exportPdf(context, state);
      case 'excel':
        _exportExcel(context, state);
      case 'csv':
        _exportCsv(context, state);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dbtVsRecoControllerProvider);
    final controller = ref.read(dbtVsRecoControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<DbtVsRecoState>(dbtVsRecoControllerProvider, (prev, next) {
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
              title: l10n.menuDbtVsReco,
              subtitle: _mccSubtitle(prefs),
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.rows.isNotEmpty,
                  onSelected: (value) => _onMenuSelected(context, state, value),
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
    DbtVsRecoState state,
    DbtVsRecoController controller,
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: DbtFieldTile(
                                icon: Icons.calendar_month_outlined,
                                label: l10n.fromDate,
                                value: state.fromDate,
                                placeholder: l10n.select,
                                onTap: () => _pickFrom(context, controller),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: DbtFieldTile(
                                icon: Icons.event_available_outlined,
                                label: l10n.toDate,
                                value: state.toDate,
                                placeholder: l10n.select,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        DbtFieldLabel(l10n.view),
                        DbtSegmentedChoice(
                          selected: state.zoneMode.name,
                          onSelected: (value) {
                            controller.setZoneMode(
                              DbtVsRecoZoneMode.values.byName(value),
                            );
                          },
                          options: [
                            for (final mode in DbtVsRecoZoneMode.values)
                              DbtChoice(value: mode.name, label: mode.label),
                          ],
                        ),
                        const SizedBox(height: 12),
                        DbtFieldLabel(l10n.filter),
                        DbtSegmentedChoice(
                          selected: state.matchMode.name,
                          onSelected: (value) {
                            controller.setMatchMode(
                              DbtVsRecoMatchMode.values.byName(value),
                            );
                          },
                          options: [
                            for (final mode in DbtVsRecoMatchMode.values)
                              DbtChoice(value: mode.name, label: mode.label),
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
        if (state.rows.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(
                    message: state.fromDate == null
                        ? l10n.selectFromDateToLoadReport
                        : l10n.noDataFound,
                  ),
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
                return DbtCentered(
                  child: _RecoCard(
                    row: state.rows[index],
                    zoneView: state.isZoneView,
                    l10n: l10n,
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
    );
  }
}

String? _mccSubtitle(PrefsService prefs) {
  final name = prefs.mccName.trim();
  final code = prefs.mccCodeVlcUploader.trim().isNotEmpty
      ? prefs.mccCodeVlcUploader.trim()
      : prefs.mccCode.trim();
  if (name.isEmpty && code.isEmpty) return null;
  if (name.isEmpty) return code;
  if (code.isEmpty) return name;
  return '$name [$code]';
}

class _RecoCard extends StatelessWidget {
  const _RecoCard({
    required this.row,
    required this.zoneView,
    required this.l10n,
  });

  final DbtVsRecoRow row;
  final bool zoneView;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final code = zoneView ? (row.zoneCode ?? '') : (row.dcsCode ?? '');
    final name = zoneView ? (row.zoneName ?? '') : (row.dcsName ?? '');
    final shownCode = code.isEmpty ? 'N/A' : code;
    final hasName = name.trim().isNotEmpty;

    return DbtRecordCard(
      icon: zoneView ? Icons.map_outlined : Icons.storefront_outlined,
      color: zoneView ? const Color(0xFF7E57C2) : const Color(0xFF1E88E5),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(hasName ? name : shownCode),
          if (hasName) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.tag_outlined, text: shownCode),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.recoQty, value: row.recoQty ?? ''),
              DbtValuePill(label: l10n.mp, value: row.mpCount ?? ''),
              DbtValuePill(
                label: l10n.incentive,
                value: row.incentiveQty ?? '',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

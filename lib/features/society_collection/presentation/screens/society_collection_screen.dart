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
import '../../data/models/society_collection_models.dart';
import '../providers/society_collection_providers.dart';
import '../utils/society_collection_exporter.dart';

class SocietyCollectionScreen extends ConsumerWidget {
  const SocietyCollectionScreen({
    super.key,
    this.args = const SocietyCollectionArgs(),
  });

  final SocietyCollectionArgs args;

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

  String _societyName(WidgetRef ref) {
    final prefs = ref.read(prefsServiceProvider);
    return prefs.currentUserName.isNotEmpty
        ? prefs.currentUserName
        : prefs.vendorName;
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
    SocietyCollectionState state,
  ) async {
    final l10n = AppLocalizations.of(context);
    if (state.rows.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await SocietyCollectionExporter.shareCsv(
        l10n: l10n,
        societyName: _societyName(ref),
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

  Future<void> _exportPdf(
    BuildContext context,
    WidgetRef ref,
    SocietyCollectionState state,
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
      await SocietyCollectionExporter.sharePdf(
        l10n: l10n,
        societyName: _societyName(ref),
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

  Future<void> _exportExcel(
    BuildContext context,
    WidgetRef ref,
    SocietyCollectionState state,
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
      await SocietyCollectionExporter.shareExcel(
        l10n: l10n,
        societyName: _societyName(ref),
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

  void _onMenuSelected(
    BuildContext context,
    WidgetRef ref,
    SocietyCollectionState state,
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

  String _fmt(String? value) {
    final n = double.tryParse(value ?? '');
    if (n == null) return value ?? '-';
    return n.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(societyCollectionControllerProvider(args));
    final controller = ref.read(
      societyCollectionControllerProvider(args).notifier,
    );
    final prefs = ref.watch(prefsServiceProvider);
    final societyName = prefs.currentUserName.isNotEmpty
        ? prefs.currentUserName
        : prefs.vendorName;

    ref.listen<SocietyCollectionState>(
      societyCollectionControllerProvider(args),
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
      },
    );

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
              title: l10n.menuSocietyCollection,
              subtitle: '$societyName [${prefs.vlcCodeUploader}]',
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
                                          onTap: state.fromDate == null
                                              ? null
                                              : () => _pickDate(
                                                  context,
                                                  current: state.toDate,
                                                  onPicked:
                                                      controller.setToDate,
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
                                child: _RowCard(
                                  row: state.rows[index],
                                  l10n: l10n,
                                  shiftLabel: _shift(
                                    state.rows[index].shift,
                                    l10n,
                                  ),
                                  fmt: _fmt,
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

class _RowCard extends StatelessWidget {
  const _RowCard({
    required this.row,
    required this.l10n,
    required this.shiftLabel,
    required this.fmt,
  });

  final SocietyCollectionRow row;
  final AppLocalizations l10n;
  final String shiftLabel;
  final String Function(String?) fmt;

  @override
  Widget build(BuildContext context) {
    return DbtRecordCard(
      icon: Icons.water_drop_outlined,
      color: const Color(0xFF1E88E5),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(
            '${row.date ?? ''} · $shiftLabel · ${row.rejectType ?? '-'}',
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: l10n.qty, value: fmt(row.qty)),
              DbtValuePill(label: l10n.fat, value: '${row.fat ?? '-'}%'),
              DbtValuePill(label: l10n.snf, value: '${row.snf ?? '-'}%'),
              DbtValuePill(label: l10n.amount, value: fmt(row.amount)),
            ],
          ),
        ],
      ),
    );
  }
}

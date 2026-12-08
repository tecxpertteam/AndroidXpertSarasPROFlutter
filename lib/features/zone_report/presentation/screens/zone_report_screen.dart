import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/routes/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/zone_report_models.dart';
import '../providers/zone_report_providers.dart';
import '../utils/zone_report_exporter.dart';

/// Native `ZoneUserReportActivity` — type Z home.
class ZoneReportScreen extends ConsumerStatefulWidget {
  const ZoneReportScreen({super.key});

  @override
  ConsumerState<ZoneReportScreen> createState() => _ZoneReportScreenState();
}

class _ZoneReportScreenState extends ConsumerState<ZoneReportScreen> {
  final _search = TextEditingController();
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.pixels >= _scroll.position.maxScrollExtent - 200) {
        ref.read(zoneReportControllerProvider.notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final state = ref.read(zoneReportControllerProvider);
    final initial = AppDateUtils.tryParseApi(state.asOnDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 2),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) {
      await ref.read(zoneReportControllerProvider.notifier).setAsOnDate(picked);
    }
  }

  Future<void> _logout() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(loginControllerProvider.notifier).logout();
      if (mounted) context.goNamed(RouteNames.login);
    }
  }

  Future<void> _showFilter() async {
    final l10n = AppLocalizations.of(context);
    final current = ref.read(zoneReportControllerProvider).viewMode;
    final selected = await showModalBottomSheet<ZoneReportViewMode>(
      context: context,
      builder: (ctx) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Text(l10n.zoneViewSummary),
                trailing: current == ZoneReportViewMode.summary
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.pop(ctx, ZoneReportViewMode.summary),
              ),
              ListTile(
                title: Text(l10n.zoneViewRouteWise),
                trailing: current == ZoneReportViewMode.routeWise
                    ? const Icon(Icons.check)
                    : null,
                onTap: () => Navigator.pop(ctx, ZoneReportViewMode.routeWise),
              ),
            ],
          ),
        );
      },
    );
    if (selected != null) {
      await ref
          .read(zoneReportControllerProvider.notifier)
          .setViewMode(selected);
    }
  }

  Future<String?> _askFileName({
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

  Future<void> _exportCsv() async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(zoneReportControllerProvider);
    if (state.filteredItems.isEmpty) {
      context.showSnackBar(l10n.noDataFound, isError: true);
      return;
    }
    await ZoneReportExporter.shareCsv(
      l10n: l10n,
      asOnDate: state.asOnDate ?? '',
      viewMode: state.viewMode,
      rows: state.filteredItems,
    );
  }

  Future<void> _exportPdf() async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(zoneReportControllerProvider);
    if (state.filteredItems.isEmpty) {
      context.showSnackBar(l10n.noDataFound, isError: true);
      return;
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final defaultName = state.viewMode == ZoneReportViewMode.summary
        ? 'Zone_Report$stamp'
        : 'Zone_Route_Report$stamp';
    final name = await _askFileName(
      title: l10n.pdfFileName,
      defaultName: defaultName,
    );
    if (name == null || !mounted) return;
    try {
      await ZoneReportExporter.sharePdf(
        l10n: l10n,
        asOnDate: state.asOnDate ?? '',
        viewMode: state.viewMode,
        rows: state.filteredItems,
        fileName: name.isEmpty ? defaultName : name,
      );
      if (mounted) {
        context.showSnackBar(l10n.pdfCreatedSuccessfully);
      }
    } catch (_) {
      if (mounted) {
        context.showSnackBar(l10n.issueWhileCreatingPdf, isError: true);
      }
    }
  }

  Future<void> _exportExcel() async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(zoneReportControllerProvider);
    if (state.filteredItems.isEmpty) {
      context.showSnackBar(l10n.noDataFound, isError: true);
      return;
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final defaultName = state.viewMode == ZoneReportViewMode.summary
        ? 'Zone_Report$stamp'
        : 'Zone_Route_Report$stamp';
    final name = await _askFileName(
      title: l10n.excelFileName,
      defaultName: defaultName,
    );
    if (name == null || !mounted) return;
    try {
      await ZoneReportExporter.shareExcel(
        l10n: l10n,
        asOnDate: state.asOnDate ?? '',
        viewMode: state.viewMode,
        rows: state.filteredItems,
        fileName: name.isEmpty ? defaultName : name,
      );
      if (mounted) {
        context.showSnackBar(l10n.excelCreatedSuccessfully);
      }
    } catch (_) {
      if (mounted) {
        context.showSnackBar(l10n.issueWhileCreatingExcel, isError: true);
      }
    }
  }

  Future<void> _confirmUnpost(ZoneReportRow row) async {
    final l10n = AppLocalizations.of(context);
    final state = ref.read(zoneReportControllerProvider);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.unpost),
        content: Text('${l10n.unpostConfirm} ${state.asOnDate ?? ''}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.unpost),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(zoneReportControllerProvider.notifier).unpost(row);
    }
  }

  void _onMenuSelected(String value) {
    switch (value) {
      case 'pdf':
        _exportPdf();
      case 'excel':
        _exportExcel();
      case 'csv':
        _exportCsv();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(zoneReportControllerProvider);
    final controller = ref.read(zoneReportControllerProvider.notifier);
    final summary = state.viewMode == ZoneReportViewMode.summary;

    ref.listen<ZoneReportState>(zoneReportControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final showEmpty = state.filteredItems.isEmpty && !state.isBusy;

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
              title: l10n.zoneReport,
              subtitle: summary ? l10n.zoneViewSummary : l10n.zoneViewRouteWise,
              actions: [
                DbtHeaderAction(
                  icon: Icons.list_alt_outlined,
                  tooltip: l10n.vlcZoneList,
                  onPressed: () => context.pushNamed(RouteNames.vlcZoneList),
                ),
                DbtHeaderAction(
                  icon: Icons.filter_list,
                  tooltip: l10n.filter,
                  onPressed: _showFilter,
                ),
                DbtHeaderMenu<String>(
                  icon: Icons.share_outlined,
                  tooltip: l10n.export,
                  enabled: !state.isBusy,
                  onSelected: _onMenuSelected,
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
                  icon: Icons.logout,
                  tooltip: l10n.logout,
                  onPressed: _logout,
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
                    controller: showEmpty ? null : _scroll,
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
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
                                    children: [
                                      DbtFieldTile(
                                        icon: Icons.calendar_month_outlined,
                                        label: l10n.asOnDate,
                                        value: state.asOnDate,
                                        placeholder: l10n.select,
                                        onTap: _pickDate,
                                      ),
                                      const SizedBox(height: 12),
                                      DbtSegmentedChoice(
                                        options: [
                                          DbtChoice(
                                            value:
                                                ZoneReportViewMode.summary.name,
                                            label: l10n.zoneViewSummary,
                                          ),
                                          DbtChoice(
                                            value: ZoneReportViewMode
                                                .routeWise
                                                .name,
                                            label: l10n.zoneViewRouteWise,
                                          ),
                                        ],
                                        selected: state.viewMode.name,
                                        onSelected: (value) =>
                                            controller.setViewMode(
                                              ZoneReportViewMode.values.byName(
                                                value,
                                              ),
                                            ),
                                      ),
                                      const SizedBox(height: 12),
                                      TextField(
                                        controller: _search,
                                        decoration: InputDecoration(
                                          hintText: l10n.search,
                                          prefixIcon: const Icon(Icons.search),
                                          isDense: true,
                                        ),
                                        onChanged: controller.setSearchQuery,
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
                          child: DbtEmptyState(message: l10n.noDataFound),
                        )
                      else if (state.filteredItems.isNotEmpty) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                            child: DbtCentered(
                              child: DbtSectionTitle(
                                title: l10n.records,
                                count: '${state.filteredItems.length}',
                              ),
                            ),
                          ),
                        ),
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                          sliver: SliverList.separated(
                            itemCount: state.filteredItems.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final row = state.filteredItems[index];
                              return DbtCentered(
                                child: _ZoneRowCard(
                                  row: row,
                                  l10n: l10n,
                                  summaryMode: summary,
                                  onUnpost: row.isDispatched && summary
                                      ? () => _confirmUnpost(row)
                                      : null,
                                ),
                              );
                            },
                          ),
                        ),
                        if (state.isLoadingMore)
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.all(16),
                              child: LoadingIndicator(),
                            ),
                          ),
                      ],
                      SliverPadding(
                        padding: EdgeInsets.only(
                          bottom: 24 + MediaQuery.paddingOf(context).bottom,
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

class _ZoneRowCard extends StatelessWidget {
  const _ZoneRowCard({
    required this.row,
    required this.l10n,
    required this.summaryMode,
    this.onUnpost,
  });

  final ZoneReportRow row;
  final AppLocalizations l10n;
  final bool summaryMode;
  final VoidCallback? onUnpost;

  @override
  Widget build(BuildContext context) {
    final dispatchColor = row.isDispatched
        ? AppColors.success
        : AppColors.error;
    final title =
        '${l10n.route}: ${row.routeCode ?? '-'}'
        '${summaryMode ? '  ·  ${row.zoneName ?? ''}' : ''}';

    return DbtRecordCard(
      icon: Icons.alt_route_outlined,
      color: summaryMode ? dispatchColor : const Color(0xFF1E88E5),
      onTap: onUnpost,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: DbtRecordTitle(title)),
              if (summaryMode) ...[
                const SizedBox(width: 8),
                Text(
                  row.dispatch ?? '-',
                  style: TextStyle(
                    color: dispatchColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
          if (summaryMode) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(
              icon: Icons.storefront_outlined,
              text: '${row.mccName ?? ''} [${row.mccCodeVlcUploader ?? ''}]',
            ),
          ],
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              DbtValuePill(label: 'OP', value: row.opBal ?? '-'),
              DbtValuePill(label: 'DCS', value: row.dcsQty ?? '-'),
              DbtValuePill(label: 'Disp', value: row.dispatchQty ?? '-'),
              DbtValuePill(label: 'Local', value: row.localSaleQty ?? '-'),
              DbtValuePill(label: 'Bal', value: row.balanceQty ?? '-'),
            ],
          ),
          if (onUnpost != null) ...[
            const SizedBox(height: 8),
            Text(
              l10n.tapToUnpost,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

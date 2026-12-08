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
import '../../data/models/farmer_registration_models.dart';
import '../providers/farmer_form_providers.dart';
import '../providers/farmer_list_providers.dart';
import '../utils/farmer_list_exporter.dart';

class FarmerListScreen extends ConsumerStatefulWidget {
  const FarmerListScreen({super.key});

  @override
  ConsumerState<FarmerListScreen> createState() => _FarmerListScreenState();
}

class _FarmerListScreenState extends ConsumerState<FarmerListScreen> {
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(farmerListControllerProvider.notifier).load();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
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

  Future<void> _exportCsv(FarmerListState state) async {
    final l10n = AppLocalizations.of(context);
    if (state.all.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final prefs = ref.read(prefsServiceProvider);
    try {
      await FarmerListExporter.shareCsv(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        rows: state.all,
      );
    } catch (e) {
      if (mounted) {
        context.showSnackBar('${l10n.unableToExport}: $e', isError: true);
      }
    }
  }

  Future<void> _exportPdf(FarmerListState state) async {
    final l10n = AppLocalizations.of(context);
    if (state.all.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final defaultName = 'Saras_Pdf$stamp';
    final name = await _askFileName(
      title: l10n.pdfFileName,
      defaultName: defaultName,
    );
    if (name == null || !mounted) return;
    final prefs = ref.read(prefsServiceProvider);
    try {
      await FarmerListExporter.sharePdf(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        rows: state.all,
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

  Future<void> _exportExcel(FarmerListState state) async {
    final l10n = AppLocalizations.of(context);
    if (state.all.isEmpty) {
      context.showSnackBar(l10n.noRecordFound, isError: true);
      return;
    }
    final stamp = DateTime.now().millisecondsSinceEpoch;
    final defaultName = 'Saras_Excel$stamp';
    final name = await _askFileName(
      title: l10n.excelFileName,
      defaultName: defaultName,
    );
    if (name == null || !mounted) return;
    final prefs = ref.read(prefsServiceProvider);
    try {
      await FarmerListExporter.shareExcel(
        l10n: l10n,
        societyName: prefs.vendorName,
        vlcCode: prefs.vlcCodeUploader,
        rows: state.all,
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

  Future<void> _openForm(FarmerFormArgs args) async {
    await context.pushNamed(RouteNames.farmerForm, extra: args);
    if (mounted) {
      ref.read(farmerListControllerProvider.notifier).load();
    }
  }

  void _onMenuSelected(FarmerListState state, String value) {
    switch (value) {
      case 'pdf':
        _exportPdf(state);
      case 'excel':
        _exportExcel(state);
      case 'csv':
        _exportCsv(state);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(farmerListControllerProvider);
    final controller = ref.read(farmerListControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);
    final society = prefs.vendorName.trim().isEmpty
        ? prefs.vlcCodeUploader
        : '${prefs.vendorName} [${prefs.vlcCodeUploader}]';

    ref.listen<FarmerListState>(farmerListControllerProvider, (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
    });

    final list = CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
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
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: l10n.searchByCodeOrName,
                        prefixIcon: const Icon(Icons.search),
                        isDense: true,
                      ),
                      onChanged: controller.search,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.visible.isEmpty && !state.isLoading)
          SliverFillRemaining(
            hasScrollBody: false,
            child: DbtEmptyState(message: l10n.noRecordFound),
          )
        else if (state.visible.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: DbtCentered(
                child: DbtSectionTitle(
                  title: l10n.records,
                  count: '${state.visible.length}',
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList.separated(
              itemCount: state.visible.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = state.visible[index];
                return DbtCentered(
                  child: _FarmerCard(
                    item: item,
                    l10n: l10n,
                    onTap: () => _openForm(
                      FarmerFormArgs(
                        isFrom: 'click',
                        mpCode: item.mpCode ?? '',
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
        const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
      ],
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
              title: l10n.menuFarmerRegistration,
              subtitle: society,
              actions: [
                DbtHeaderMenu<String>(
                  icon: Icons.ios_share_outlined,
                  tooltip: l10n.export,
                  enabled: state.all.isNotEmpty,
                  onSelected: (value) => _onMenuSelected(state, value),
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
                  isLoading: state.isLoading,
                  child: state.visible.isEmpty
                      ? list
                      : RefreshIndicator(
                          onRefresh: controller.load,
                          child: list,
                        ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.addFarmer,
            icon: Icons.add_rounded,
            onPressed: () => _openForm(const FarmerFormArgs(isFrom: 'plus')),
          ),
        ),
      ),
    );
  }
}

class _FarmerCard extends StatelessWidget {
  const _FarmerCard({
    required this.item,
    required this.l10n,
    required this.onTap,
  });

  final FarmerListItem item;
  final AppLocalizations l10n;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final code = item.mpCodeVlcUploader ?? item.mpCode ?? '';
    final father = item.fatherName ?? '';
    final phone = item.telphone ?? '';
    final jan = item.janAadharNo ?? '';
    final details = [
      if (father.isNotEmpty) 'F: $father',
      if (phone.isNotEmpty) phone,
      if (jan.isNotEmpty) 'JA: $jan',
    ].join(' · ');

    return DbtRecordCard(
      icon: Icons.person_outline,
      color: const Color(0xFF1E88E5),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(code),
          if ((item.mpName ?? '').isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.badge_outlined, text: item.mpName!),
          ],
          if (details.isNotEmpty) ...[
            const SizedBox(height: 4),
            DbtRecordDetail(icon: Icons.info_outline, text: details),
          ],
          if ((item.status ?? '').isNotEmpty) ...[
            const SizedBox(height: 8),
            DbtValuePill(label: l10n.status, value: item.status!),
          ],
        ],
      ),
    );
  }
}

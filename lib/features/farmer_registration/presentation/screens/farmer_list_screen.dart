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
  final _tableScrollController = ScrollController();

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
    _tableScrollController.dispose();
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
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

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
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
              child: DbtCentered(
                child: DbtSectionTitle(
                  title: l10n.records,
                  count: '${state.visible.length}',
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: DbtCentered(
                child: Material(
                  color: scheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(
                      color: scheme.outlineVariant.withValues(
                        alpha: isDark ? 0.5 : 0.6,
                      ),
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Scrollbar(
                    controller: _tableScrollController,
                    thumbVisibility: true,
                    child: SingleChildScrollView(
                      controller: _tableScrollController,
                      scrollDirection: Axis.horizontal,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _TableHeader(l10n: l10n),
                          for (var i = 0; i < state.visible.length; i++)
                            _TableRow(
                              index: i,
                              item: state.visible[i],
                              onTap: () {
                                final item = state.visible[i];
                                final verifyVal = item.janVerified1 ??
                                    (item.janVerified == '1'
                                        ? 'Y'
                                        : (item.janVerified == '0'
                                            ? 'N'
                                            : ''));
                                _openForm(
                                  FarmerFormArgs(
                                    isFrom: 'click',
                                    mpCode: item.mpCode ?? '',
                                    janVerify: verifyVal,
                                    janAcc: item.jaAcc ?? '',
                                    janIfsc: item.jaIfsc ?? '',
                                    janBankName: item.jaBankName ?? '',
                                  ),
                                );
                              },
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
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

class _TableHeader extends StatelessWidget {
  const _TableHeader({required this.l10n});

  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: dbtAccentBlue(context).withValues(alpha: isDark ? 0.2 : 0.08),
        border: Border(
          bottom: BorderSide(
            color: theme.colorScheme.outlineVariant.withValues(
              alpha: isDark ? 0.5 : 0.6,
            ),
            width: 1.5,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          _HeaderCell(label: l10n.code, width: 100),
          _HeaderCell(label: l10n.name, width: 130),
          _HeaderCell(label: l10n.gender, width: 70),
          _HeaderCell(label: l10n.number, width: 115),
          _HeaderCell(label: l10n.status, width: 95),
          _HeaderCell(label: l10n.jaVerify, width: 100),
          _HeaderCell(label: l10n.jaName, width: 120),
          _HeaderCell(label: l10n.jaMobile, width: 115),
          _HeaderCell(label: l10n.jaAccountNo, width: 140),
          _HeaderCell(label: l10n.jaIfsc, width: 115),
          _HeaderCell(label: l10n.jaBankName, width: 140),
        ],
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell({required this.label, required this.width});

  final String label;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: theme.textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w700,
          color: dbtAccentBlue(context),
        ),
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  const _TableRow({
    required this.index,
    required this.item,
    required this.onTap,
  });

  final int index;
  final FarmerListItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final code = (item.mpCodeVlcUploader ?? item.mpCode ?? '').trim();
    final name = (item.mpName ?? '').trim();
    final gender = (item.gender ?? '').trim();
    final phone = (item.telphone ?? '').trim();
    final status = (item.status ?? '').trim();
    final jaName = (item.jaNameEng ?? '').trim();
    final jaMobile = (item.jaMobile ?? '').trim();
    final jaAcc = (item.jaAcc ?? '').trim();
    final jaIfsc = (item.jaIfsc ?? '').trim();
    final jaBank = (item.jaBankName ?? '').trim();

    final verifyRaw = item.janVerified1 ??
        (item.janVerified == '1' ? 'Y' : (item.janVerified == '0' ? 'N' : ''));
    final verifyStr = verifyRaw.trim();
    final isVerified = verifyStr.toUpperCase() == 'Y';
    final isActive = status.toLowerCase() == 'active';

    final bg = index.isEven
        ? scheme.surface
        : (isDark
            ? scheme.surfaceContainerHigh.withValues(alpha: 0.25)
            : scheme.surfaceContainerLowest.withValues(alpha: 0.5));

    final accentColor = dbtAccentBlue(context);
    final errorColor = scheme.error;

    return Material(
      color: bg,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: scheme.outlineVariant.withValues(
                  alpha: isDark ? 0.2 : 0.3,
                ),
              ),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              // Code
              _DataCell(
                text: code.isNotEmpty ? code : 'N/A',
                color: code.isNotEmpty ? accentColor : errorColor,
                width: 100,
                isBold: true,
              ),
              // Name
              _DataCell(
                text: name.isNotEmpty ? name : 'N/A',
                color: name.isNotEmpty ? scheme.onSurface : errorColor,
                width: 130,
                isBold: true,
              ),
              // Gender
              _GenderCell(gender: gender, width: 70),
              // Number
              _DataCell(
                text: phone.isNotEmpty ? phone : 'N/A',
                color: phone.isNotEmpty ? scheme.onSurface : errorColor,
                width: 115,
              ),
              // Status Chip
              _ChipCell(
                label: status.isNotEmpty ? status : 'N/A',
                positive: isActive,
                width: 95,
              ),
              // JA Verify Chip
              _ChipCell(
                label: verifyStr.isNotEmpty ? verifyStr : 'N/A',
                positive: isVerified,
                width: 100,
              ),
              // JA Name
              _DataCell(
                text: jaName.isNotEmpty ? jaName : 'N/A',
                color: jaName.isNotEmpty ? scheme.onSurface : errorColor,
                width: 120,
              ),
              // JA Mob
              _DataCell(
                text: jaMobile.isNotEmpty ? jaMobile : 'N/A',
                color: jaMobile.isNotEmpty ? scheme.onSurface : errorColor,
                width: 115,
              ),
              // JA Account No
              _DataCell(
                text: jaAcc.isNotEmpty ? jaAcc : 'N/A',
                color: jaAcc.isNotEmpty ? scheme.onSurface : errorColor,
                width: 140,
              ),
              // JA IFSC
              _DataCell(
                text: jaIfsc.isNotEmpty ? jaIfsc : 'N/A',
                color: jaIfsc.isNotEmpty ? scheme.onSurface : errorColor,
                width: 115,
              ),
              // JA Bank Name
              _DataCell(
                text: jaBank.isNotEmpty ? jaBank : 'N/A',
                color: jaBank.isNotEmpty ? scheme.onSurface : errorColor,
                width: 140,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DataCell extends StatelessWidget {
  const _DataCell({
    required this.text,
    required this.color,
    required this.width,
    this.isBold = false,
  });

  final String text;
  final Color color;
  final double width;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      child: Text(
        text,
        textAlign: TextAlign.center,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          fontSize: 12,
          fontWeight: isBold ? FontWeight.w700 : FontWeight.w500,
          color: color,
        ),
      ),
    );
  }
}

class _GenderCell extends StatelessWidget {
  const _GenderCell({required this.gender, required this.width});

  final String gender;
  final double width;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = dbtAccentBlue(context);
    final isFemale = gender.toUpperCase() == 'F';
    final isMale = gender.toUpperCase() == 'M';

    final text = gender.isNotEmpty ? gender : 'N/A';
    final color = isFemale
        ? const Color(0xFFE91E63)
        : (isMale ? accent : theme.colorScheme.error);

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.center,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          text,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _ChipCell extends StatelessWidget {
  const _ChipCell({
    required this.label,
    required this.positive,
    required this.width,
  });

  final String label;
  final bool positive;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 4),
      alignment: Alignment.center,
      child: DbtStatusChip(label: label, positive: positive),
    );
  }
}

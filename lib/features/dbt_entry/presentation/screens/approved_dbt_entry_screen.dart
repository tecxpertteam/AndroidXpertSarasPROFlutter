import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/approved_dbt_models.dart';
import '../providers/approved_dbt_providers.dart';
import '../widgets/dbt_entry_chrome.dart';
import '../widgets/dbt_entry_form_widgets.dart';
import '../widgets/dbt_entry_summary_card.dart';
import '../widgets/purchase_register_photo_flow.dart';

class ApprovedDbtEntryScreen extends ConsumerStatefulWidget {
  const ApprovedDbtEntryScreen({super.key, required this.args});

  final ApprovedDbtArgs args;

  @override
  ConsumerState<ApprovedDbtEntryScreen> createState() =>
      _ApprovedDbtEntryScreenState();
}

class _ApprovedDbtEntryScreenState
    extends ConsumerState<ApprovedDbtEntryScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(ApprovedDbtController controller) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      // The new cycle loads unfiltered, so the search box must not keep
      // showing the previous cycle's query.
      _clearSearch(controller);
      await controller.selectFromDate(picked);
    }
  }

  void _clearSearch(ApprovedDbtController controller) {
    _searchController.clear();
    controller.search('');
  }

  Future<void> _onPrimaryAction(ApprovedDbtController controller) async {
    if (widget.args.isSubmitMode) {
      await controller.submit();
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => _ApproveDeclarationDialog(
        fromDate: ref.read(approvedDbtControllerProvider(widget.args)).fromDate,
        toDate: ref.read(approvedDbtControllerProvider(widget.args)).toDate,
      ),
    );
    if (confirmed == true) {
      await controller.approve();
    }
  }

  TextInputType _qtyInputType(String decimalSetting) {
    if (decimalSetting == '0') return TextInputType.number;
    return const TextInputType.numberWithOptions(decimal: true);
  }

  List<TextInputFormatter> _qtyFormatters(String decimalSetting) {
    if (decimalSetting == '0') {
      return [FilteringTextInputFormatter.digitsOnly];
    }
    if (decimalSetting == '1') {
      return [FilteringTextInputFormatter.allow(RegExp(r'^\d{0,7}'))];
    }
    return [FilteringTextInputFormatter.allow(RegExp(r'^\d{0,7}(\.\d{0,1})?'))];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = widget.args;
    final prefs = ref.watch(prefsServiceProvider);
    final decimalSetting = prefs.getString(StorageKeys.prefDecimalSetting);
    final state = ref.watch(approvedDbtControllerProvider(args));
    final controller = ref.read(approvedDbtControllerProvider(args).notifier);

    ref.listen<ApprovedDbtState>(approvedDbtControllerProvider(args), (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.needsPurchasePhoto &&
          next.needsPurchasePhoto != prev?.needsPurchasePhoto) {
        controller.clearPurchasePhotoPrompt();
        PurchaseRegisterPhotoFlow.run(
          context: context,
          upload: (file, farmers) => controller.uploadPurchaseRegisterPhoto(
            file: file,
            totalFarmers: farmers,
          ),
        );
      }
    });

    final title = args.isSubmitMode ? l10n.menuDbtEntry : l10n.menuApproveDbt;
    final actionLabel = args.isSubmitMode ? l10n.submit : l10n.menuApproveDbt;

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
              title: title,
              subtitle: '${args.vlcName} [${args.vlcCode}]',
            ),
            Expanded(
              // Status-bar inset is already applied by the header.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: _buildBody(
                    l10n: l10n,
                    state: state,
                    controller: controller,
                    decimalSetting: decimalSetting,
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: actionLabel,
            icon: args.isSubmitMode
                ? Icons.send_rounded
                : Icons.verified_outlined,
            onPressed: state.actionsLocked || state.isBusy
                ? null
                : () => _onPrimaryAction(controller),
          ),
        ),
      ),
    );
  }

  Widget _buildBody({
    required AppLocalizations l10n,
    required ApprovedDbtState state,
    required ApprovedDbtController controller,
    required String decimalSetting,
  }) {
    final editable = widget.args.isSubmitMode && !state.actionsLocked;
    final inputType = _qtyInputType(decimalSetting);
    final formatters = _qtyFormatters(decimalSetting);
    final total = state.farmers.length;
    final shown = state.filtered.length;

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
                  child: DbtEntrySummaryCard(
                    farmers: state.summaryFarmers,
                    qty: state.summaryQty,
                    amount: state.summaryAmount,
                    badge: '${l10n.billedQty}: ${state.billedQty}',
                  ),
                ),
              ),
            ],
          ),
        ),
        if (state.actionsLocked)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
              child: DbtCentered(
                child: DbtLockedBanner(message: l10n.dbtEntryLocked),
              ),
            ),
          ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: DbtCentered(
              child: DbtSectionCard(
                icon: Icons.event_note_outlined,
                color: const Color(0xFF1E88E5),
                title: l10n.paymentCycle,
                child: Row(
                  children: [
                    Expanded(
                      child: DbtFieldTile(
                        icon: Icons.calendar_month_outlined,
                        label: l10n.fromDate,
                        value: state.fromDate,
                        placeholder: l10n.select,
                        onTap: () => _pickDate(controller),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: DbtFieldTile(
                        icon: Icons.event_available_outlined,
                        label: l10n.toDate,
                        value: state.toDate,
                        placeholder: '—',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (total > 0) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: DbtCentered(
                child: DbtSectionTitle(
                  title: l10n.farmerCount,
                  count: shown == total ? '$total' : '$shown / $total',
                ),
              ),
            ),
          ),
          // Stays in view while the list scrolls underneath.
          SliverPersistentHeader(
            pinned: true,
            delegate: _PinnedSearchDelegate(
              background: Theme.of(context).scaffoldBackgroundColor,
              child: _SearchField(
                controller: _searchController,
                hint: l10n.searchFarmer,
                onChanged: controller.search,
                onClear: () => _clearSearch(controller),
              ),
            ),
          ),
        ],
        if (state.filtered.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: _EmptyState(
              icon: state.fromDate == null
                  ? Icons.calendar_month_outlined
                  : Icons.person_search_outlined,
              message: state.fromDate == null
                  ? l10n.selectFromDateToLoadFarmers
                  : l10n.noFarmersFound,
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 20),
            sliver: SliverList.separated(
              itemCount: shown,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final item = state.filtered[index];
                return DbtCentered(
                  // Keyed per farmer so a row never keeps the text typed for
                  // another farmer after the list is filtered.
                  key: ValueKey(
                    '$index|${item.mpCodeVlcUploader}|${item.mpCode}',
                  ),
                  child: _BulkFarmerCard(
                    item: item,
                    editable: editable,
                    inputType: inputType,
                    formatters: formatters,
                    onQtyChanged: (value) => controller.updateQty(item, value),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.controller,
    required this.hint,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final String hint;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textInputAction: TextInputAction.search,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: hint,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return IconButton(
              tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
              icon: const Icon(Icons.close_rounded, size: 20),
              onPressed: onClear,
            );
          },
        ),
      ),
    );
  }
}

class _PinnedSearchDelegate extends SliverPersistentHeaderDelegate {
  const _PinnedSearchDelegate({required this.background, required this.child});

  final Color background;
  final Widget child;

  static const _extent = 72.0;

  @override
  double get minExtent => _extent;

  @override
  double get maxExtent => _extent;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: background,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DbtCentered(child: child),
      ),
    );
  }

  @override
  bool shouldRebuild(covariant _PinnedSearchDelegate oldDelegate) {
    return oldDelegate.background != background || oldDelegate.child != child;
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.icon, required this.message});

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DbtIconTile(icon: icon, color: dbtAccentBlue(context), size: 64),
          const SizedBox(height: 14),
          Text(
            message,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

/// One farmer: name, code and father name on the left, the DBT qty (editable
/// in submit mode) and the actual qty on the right.
class _BulkFarmerCard extends StatefulWidget {
  const _BulkFarmerCard({
    required this.item,
    required this.editable,
    required this.inputType,
    required this.formatters,
    required this.onQtyChanged,
  });

  final BulkFarmerItem item;
  final bool editable;
  final TextInputType inputType;
  final List<TextInputFormatter> formatters;
  final ValueChanged<String> onQtyChanged;

  @override
  State<_BulkFarmerCard> createState() => _BulkFarmerCardState();
}

class _BulkFarmerCardState extends State<_BulkFarmerCard> {
  late final TextEditingController _qtyController;

  @override
  void initState() {
    super.initState();
    _qtyController = TextEditingController(text: widget.item.qty ?? '');
  }

  @override
  void didUpdateWidget(covariant _BulkFarmerCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    final next = widget.item.qty ?? '';
    if (!_qtyController.selection.isValid ||
        _qtyController.text != next && !FocusScope.of(context).hasFocus) {
      if (_qtyController.text != next) {
        _qtyController.text = next;
      }
    }
  }

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  /// Same rule the controller enforces on submit: qty may not exceed a
  /// non-zero actual qty.
  bool get _exceedsActual {
    final qty = double.tryParse(widget.item.qty ?? '') ?? 0;
    final actual = double.tryParse(widget.item.actualQty ?? '') ?? 0;
    return actual > 0 && qty > actual;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final code = widget.item.mpCodeVlcUploader;
    final hasCode = code?.isNotEmpty == true;
    final father = widget.item.fatherName;
    final actual = (widget.item.actualQty?.isNotEmpty == true)
        ? widget.item.actualQty!
        : '0.0';
    final exceeds = _exceedsActual;
    final codeColor = hasCode ? dbtAccentBlue(context) : scheme.error;

    OutlineInputBorder border(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
    }

    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: isDark ? 0.5 : 0.6),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 10),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.mpName ?? '',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: codeColor.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          hasCode ? code! : l10n.na,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: codeColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      Text(
                        father?.isNotEmpty == true ? '($father)' : l10n.na,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            SizedBox(
              width: 96,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Room for the floating label above the field's border.
                  const SizedBox(height: 6),
                  TextField(
                    controller: _qtyController,
                    enabled: widget.editable,
                    textAlign: TextAlign.center,
                    keyboardType: widget.inputType,
                    inputFormatters: widget.formatters,
                    // Explicit colour so a read-only qty stays easy to read.
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: exceeds ? scheme.error : scheme.onSurface,
                    ),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: l10n.qty,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 11,
                      ),
                      fillColor: widget.editable
                          ? null
                          : scheme.surfaceContainerHighest.withValues(
                              alpha: 0.45,
                            ),
                      enabledBorder: exceeds ? border(scheme.error) : null,
                      focusedBorder: exceeds ? border(scheme.error, 1.5) : null,
                      disabledBorder: border(
                        exceeds
                            ? scheme.error
                            : scheme.outlineVariant.withValues(alpha: 0.5),
                      ),
                    ),
                    onChanged: (value) {
                      if (value.startsWith('0') &&
                          value.length > 1 &&
                          !value.startsWith('0.')) {
                        _qtyController.text = '';
                        widget.onQtyChanged('');
                        return;
                      }
                      widget.onQtyChanged(value);
                    },
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${l10n.actual}: $actual',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: exceeds ? scheme.error : scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ApproveDeclarationDialog extends StatefulWidget {
  const _ApproveDeclarationDialog({
    required this.fromDate,
    required this.toDate,
  });

  final String? fromDate;
  final String? toDate;

  @override
  State<_ApproveDeclarationDialog> createState() =>
      _ApproveDeclarationDialogState();
}

class _ApproveDeclarationDialogState extends State<_ApproveDeclarationDialog> {
  bool _checked = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      title: Text(l10n.declaration),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'I hereby declare that DBT data for ${widget.fromDate ?? ''} to ${widget.toDate ?? ''} is correct and ready for approval.',
          ),
          const SizedBox(height: 12),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _checked,
            onChanged: (v) => setState(() => _checked = v ?? false),
            title: Text(l10n.iAgree),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(AppLocalizations.of(context).cancel),
        ),
        if (_checked)
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.approve),
          ),
      ],
    );
  }
}

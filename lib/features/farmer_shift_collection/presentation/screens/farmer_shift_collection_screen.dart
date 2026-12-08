import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/data/models/dbt_entry_models.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../data/models/farmer_shift_models.dart';
import '../providers/farmer_shift_providers.dart';

class FarmerShiftCollectionScreen extends ConsumerStatefulWidget {
  const FarmerShiftCollectionScreen({super.key});

  @override
  ConsumerState<FarmerShiftCollectionScreen> createState() =>
      _FarmerShiftCollectionScreenState();
}

class _FarmerShiftCollectionScreenState
    extends ConsumerState<FarmerShiftCollectionScreen> {
  final _qty = TextEditingController();
  final _fat = TextEditingController();
  final _snf = TextEditingController();

  @override
  void dispose() {
    _qty.dispose();
    _fat.dispose();
    _snf.dispose();
    super.dispose();
  }

  void _sync(FarmerShiftState state) {
    if (_qty.text != state.qty) _qty.text = state.qty;
    if (_fat.text != state.fat) _fat.text = state.fat;
    if (_snf.text != state.snf) _snf.text = state.snf;
  }

  Future<void> _pickDate() async {
    final state = ref.read(farmerShiftControllerProvider);
    final initial =
        AppDateUtils.tryParseApi(state.selectedDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 2),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) {
      await ref.read(farmerShiftControllerProvider.notifier).setDate(picked);
    }
  }

  /// The code shown next to a farmer's name, as in the old dropdown.
  static String? _farmerCode(MpDataItem farmer) {
    return farmer.mpCodeVlcUploader ?? farmer.mpCode;
  }

  Future<void> _pickFarmer(FarmerShiftState state, MpDataItem? current) async {
    FocusScope.of(context).unfocus();
    final picked = await showDbtFarmerPicker(
      context: context,
      farmers: state.farmers,
      selected: current,
      codeOf: _farmerCode,
    );
    if (picked != null) {
      await ref
          .read(farmerShiftControllerProvider.notifier)
          .selectFarmer(picked.mpCode ?? '');
    }
  }

  Future<void> _confirmDelete() async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(l10n.deleteCollectionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true) {
      await ref.read(farmerShiftControllerProvider.notifier).delete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(farmerShiftControllerProvider);
    final controller = ref.read(farmerShiftControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<FarmerShiftState>(farmerShiftControllerProvider, (prev, next) {
      _sync(next);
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
              title: l10n.menuFarmerShiftCollection,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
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
                        child: _buildBody(l10n, state, controller),
                      ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : DbtActionBar(
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: DbtDeleteButton(
                        label: l10n.delete,
                        onPressed: state.isBusy ? null : _confirmDelete,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: DbtPrimaryButton(
                        label: l10n.submit,
                        icon: Icons.check_rounded,
                        onPressed: state.isBusy ? null : controller.save,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildBody(
    AppLocalizations l10n,
    FarmerShiftState state,
    FarmerShiftController controller,
  ) {
    final farmer = state.selectedMpCode.isEmpty
        ? null
        : state.farmers
              .where((f) => (f.mpCode ?? '') == state.selectedMpCode)
              .firstOrNull;

    Widget section(Widget child, {double top = 14}) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: EdgeInsets.fromLTRB(16, top, 16, 0),
          child: DbtCentered(child: child),
        ),
      );
    }

    return CustomScrollView(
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        DbtFieldTile(
                          icon: Icons.calendar_month_outlined,
                          label: l10n.date,
                          value: state.selectedDate,
                          placeholder: l10n.select,
                          onTap: _pickDate,
                        ),
                        const SizedBox(height: 14),
                        DbtFieldLabel(l10n.shift),
                        DbtSegmentedChoice(
                          selected: state.shift,
                          onSelected: controller.setShift,
                          options: [
                            DbtChoice(
                              value: 'M',
                              label: l10n.morning,
                              icon: Icons.wb_sunny_outlined,
                            ),
                            DbtChoice(
                              value: 'E',
                              label: l10n.evening,
                              icon: Icons.nightlight_outlined,
                            ),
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
        section(
          DbtSectionCard(
            icon: Icons.person_outline_rounded,
            color: const Color(0xFF7E57C2),
            title: l10n.farmer,
            child: DbtSelectorTile(
              selected: farmer != null,
              title: (farmer?.mpName ?? '').trim(),
              subtitle: farmer == null
                  ? ''
                  : (_farmerCode(farmer) ?? '').trim(),
              placeholder: l10n.selectFarmer,
              onTap: () => _pickFarmer(state, farmer),
            ),
          ),
        ),
        section(
          DbtSectionCard(
            icon: Icons.water_drop_outlined,
            color: const Color(0xFF00A99D),
            title: l10n.milkDetails,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DbtFieldLabel(l10n.milkType),
                DbtSegmentedChoice(
                  selected: state.milkType,
                  onSelected: controller.setMilkType,
                  options: [
                    DbtChoice(value: 'M', label: l10n.milkMix),
                    DbtChoice(value: 'B', label: l10n.milkBuffalo),
                    DbtChoice(value: 'C', label: l10n.milkCow),
                  ],
                ),
                const SizedBox(height: 14),
                DbtFieldLabel(l10n.uom),
                DbtSegmentedChoice(
                  selected: state.uom,
                  onSelected: controller.setUom,
                  options: [
                    for (final uom in state.uomOptions)
                      DbtChoice(value: uom, label: uom),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _NumberField(
                        controller: _qty,
                        label: l10n.qty,
                        onChanged: (v) => controller.updateEntry(qty: v),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _NumberField(
                        controller: _fat,
                        label: l10n.fat,
                        onChanged: (v) => controller.updateEntry(fat: v),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _NumberField(
                        controller: _snf,
                        label: l10n.snf,
                        onChanged: (v) => controller.updateEntry(snf: v),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        section(
          DbtSectionTitle(
            title: l10n.shiftSummary,
            count: state.summary.isEmpty ? null : '${state.summary.length}',
          ),
          top: 22,
        ),
        if (state.totals != null)
          section(
            _TotalsCard(totals: state.totals!, showRate: state.showRateAmount),
            top: 10,
          ),
        if (state.summary.isEmpty)
          SliverToBoxAdapter(
            child: _EmptySummary(message: l10n.noSummaryRecords),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            sliver: SliverList.separated(
              itemCount: state.summary.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (context, index) => DbtCentered(
                child: _SummaryRowCard(
                  row: state.summary[index],
                  showRate: state.showRateAmount,
                ),
              ),
            ),
          ),
        const SliverPadding(padding: EdgeInsets.only(bottom: 20)),
      ],
    );
  }
}

/// Decimal entry box for Qty / FAT / SNF.
class _NumberField extends StatelessWidget {
  const _NumberField({
    required this.controller,
    required this.label,
    required this.onChanged,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      textAlign: TextAlign.center,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        isDense: true,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 14,
        ),
      ),
      onChanged: onChanged,
    );
  }
}

/// Shift totals: samples, qty, FAT and SNF, plus rate and amount when the
/// society is allowed to see them.
class _TotalsCard extends StatelessWidget {
  const _TotalsCard({required this.totals, required this.showRate});

  final ShiftTotalItem totals;
  final bool showRate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;

    final samples = (label: l10n.samples, value: totals.samples ?? '-');
    final qty = (label: l10n.qty, value: totals.qty ?? '-');
    final fat = (label: l10n.fat, value: totals.fat ?? '-');
    final snf = (label: l10n.snf, value: totals.snf ?? '-');
    final rate = (label: l10n.rate, value: totals.rate ?? '-');
    final amount = (label: l10n.amount, value: totals.amount ?? '-');

    final rows = showRate
        ? [
            [samples, qty, amount],
            [fat, snf, rate],
          ]
        : [
            [samples, qty, fat, snf],
          ];

    final divider = Container(
      width: 1,
      height: 32,
      color: scheme.outlineVariant.withValues(alpha: 0.6),
    );

    return DbtCard(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 14),
      child: Column(
        children: [
          for (var r = 0; r < rows.length; r++) ...[
            if (r > 0)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 12,
                ),
                child: Divider(
                  height: 1,
                  color: scheme.outlineVariant.withValues(alpha: 0.6),
                ),
              ),
            Row(
              children: [
                for (var i = 0; i < rows[r].length; i++) ...[
                  if (i > 0) divider,
                  Expanded(
                    child: _Metric(
                      label: rows[r][i].label,
                      value: rows[r][i].value,
                      centered: true,
                      large: true,
                    ),
                  ),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Label above a bold value that shrinks to fit its column.
class _Metric extends StatelessWidget {
  const _Metric({
    required this.label,
    required this.value,
    this.centered = false,
    this.large = false,
  });

  final String label;
  final String value;
  final bool centered;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final valueStyle = large
        ? theme.textTheme.titleMedium
        : theme.textTheme.titleSmall;

    return Padding(
      padding: centered
          ? const EdgeInsets.symmetric(horizontal: 6)
          : const EdgeInsets.only(right: 8),
      child: Column(
        crossAxisAlignment: centered
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: centered
                ? Alignment.center
                : AlignmentDirectional.centerStart,
            child: Text(
              value,
              maxLines: 1,
              style: valueStyle?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// One collected sample in the shift summary.
class _SummaryRowCard extends StatelessWidget {
  const _SummaryRowCard({required this.row, required this.showRate});

  final ShiftSummaryRow row;
  final bool showRate;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final accent = dbtAccentBlue(context);

    final (milkLabel, milkColor) = switch ((row.milkType ?? '').toUpperCase()) {
      // Lighter indigo in dark mode, where the regular one is hard to read.
      'B' => (
        l10n.milkBuffalo,
        isDark ? const Color(0xFF9FA8DA) : const Color(0xFF5C6BC0),
      ),
      'C' => (l10n.milkCow, const Color(0xFFF57C00)),
      _ => (l10n.milkMix, const Color(0xFF00A99D)),
    };
    final qty = '${row.qty ?? '-'} ${row.uom ?? ''}'.trim();

    Widget pill(String text, Color color) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.22 : 0.12),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelMedium?.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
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
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.person_outline_rounded, size: 18, color: accent),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    row.mpCode ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                pill(milkLabel, milkColor),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  flex: 4,
                  child: _Metric(label: l10n.qty, value: qty),
                ),
                Expanded(
                  flex: 3,
                  child: _Metric(label: l10n.fat, value: row.fat ?? '-'),
                ),
                Expanded(
                  flex: 3,
                  child: _Metric(label: l10n.snf, value: row.snf ?? '-'),
                ),
                if (showRate)
                  Expanded(
                    flex: 4,
                    child: _Metric(
                      label: l10n.amount,
                      value: row.amount ?? '-',
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptySummary extends StatelessWidget {
  const _EmptySummary({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 28, 32, 12),
      child: Column(
        children: [
          DbtIconTile(
            icon: Icons.receipt_long_outlined,
            color: dbtAccentBlue(context),
            size: 56,
          ),
          const SizedBox(height: 12),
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

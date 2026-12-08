import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_record_widgets.dart';
import '../../data/models/collection_entry_models.dart';
import '../providers/collection_entry_providers.dart';

class DcsCollectionEntryScreen extends ConsumerWidget {
  const DcsCollectionEntryScreen({super.key});

  Future<void> _addDcs(BuildContext context, WidgetRef ref) async {
    final result = await context.pushNamed<DcsOtherPickResult>(
      RouteNames.dcsOtherList,
    );
    if (result == null || !context.mounted) return;
    final ok = ref
        .read(dcsCollectionControllerProvider.notifier)
        .addOtherDcs(result);
    if (!ok && context.mounted) {
      context.showSnackBar(
        AppLocalizations.of(context).dcsAlreadyAddedBothShifts(result.vlcName),
        isError: true,
      );
    }
  }

  Future<void> _pickDate(BuildContext context, WidgetRef ref) async {
    final state = ref.read(dcsCollectionControllerProvider);
    if (state.limits.todayOnly) {
      context.showSnackBar(
        AppLocalizations.of(context).onlyTodayDate,
        isError: true,
      );
      return;
    }
    final initial =
        AppDateUtils.tryParseApi(state.selectedDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 2),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) {
      await ref.read(dcsCollectionControllerProvider.notifier).setDate(picked);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsCollectionControllerProvider);
    final controller = ref.read(dcsCollectionControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);
    final canSave = !state.isBusy && !state.isLoading && state.entryAllowed;

    ref.listen<DcsCollectionState>(dcsCollectionControllerProvider, (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved) {
        context.pop();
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
              title: l10n.menuDcsCollection,
              subtitle: '${prefs.mccName} [${prefs.mccCodeVlcUploader}]',
              actions: [
                DbtHeaderAction(
                  icon: Icons.add_rounded,
                  tooltip: l10n.addDcs,
                  onPressed: state.isBusy || state.isLoading
                      ? null
                      : () => _addDcs(context, ref),
                ),
              ],
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? const DbtLoadingBody()
                    : LoadingOverlay(
                        isLoading: state.isBusy,
                        child: _buildBody(
                          context,
                          l10n,
                          state,
                          controller,
                          onPickDate: () => _pickDate(context, ref),
                        ),
                      ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : DbtActionBar(
                child: DbtPrimaryButton(
                  label: l10n.save,
                  icon: Icons.save_outlined,
                  onPressed: canSave ? controller.save : null,
                ),
              ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    AppLocalizations l10n,
    DcsCollectionState state,
    DcsCollectionController controller, {
    required VoidCallback onPickDate,
  }) {
    final qty = state.totalQty;
    final fatPct = qty > 0 ? (state.totalFatKg * 100) / qty : 0.0;
    final snfPct = qty > 0 ? (state.totalSnfKg * 100) / qty : 0.0;
    final enabled = state.entryAllowed && !state.isBusy;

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
                          onTap: onPickDate,
                        ),
                        if (!state.entryAllowed) ...[
                          const SizedBox(height: 12),
                          const DbtLockedBanner(
                            message: 'DCS entry time window has expired',
                          ),
                        ],
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            DbtValuePill(
                              label: l10n.qty,
                              value: qty.toStringAsFixed(2),
                            ),
                            DbtValuePill(
                              label: l10n.fatPercent,
                              value: fatPct.toStringAsFixed(2),
                            ),
                            DbtValuePill(
                              label: l10n.snfPercent,
                              value: snfPct.toStringAsFixed(2),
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
        if (state.rows.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: state.isBusy
                ? const SizedBox.shrink()
                : DbtEmptyState(message: l10n.noDcsFound),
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
                  child: _DcsRowCard(
                    row: row,
                    enabled: enabled,
                    onChanged: (qty, fat, snf) {
                      controller.updateRow(index, qty: qty, fat: fat, snf: snf);
                    },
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

class _DcsRowCard extends StatefulWidget {
  const _DcsRowCard({
    required this.row,
    required this.enabled,
    required this.onChanged,
  });

  final DcsEntryRow row;
  final bool enabled;
  final void Function(String? qty, String? fat, String? snf) onChanged;

  @override
  State<_DcsRowCard> createState() => _DcsRowCardState();
}

class _DcsRowCardState extends State<_DcsRowCard> {
  late final TextEditingController _qty;
  late final TextEditingController _fat;
  late final TextEditingController _snf;

  @override
  void initState() {
    super.initState();
    _qty = TextEditingController(text: widget.row.qty);
    _fat = TextEditingController(text: widget.row.fat);
    _snf = TextEditingController(text: widget.row.snf);
  }

  @override
  void didUpdateWidget(covariant _DcsRowCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.row.qty != widget.row.qty && _qty.text != widget.row.qty) {
      _qty.text = widget.row.qty;
    }
    if (oldWidget.row.fat != widget.row.fat && _fat.text != widget.row.fat) {
      _fat.text = widget.row.fat;
    }
    if (oldWidget.row.snf != widget.row.snf && _snf.text != widget.row.snf) {
      _snf.text = widget.row.snf;
    }
  }

  @override
  void dispose() {
    _qty.dispose();
    _fat.dispose();
    _snf.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final row = widget.row;
    final morning = row.iShift.toUpperCase() == 'M';
    final shift = morning
        ? l10n.morning
        : row.iShift.toUpperCase() == 'E'
        ? l10n.evening
        : row.shiftLabel;

    return DbtRecordCard(
      icon: morning ? Icons.wb_sunny_outlined : Icons.nights_stay_outlined,
      color: morning ? const Color(0xFFF57C00) : const Color(0xFF5C6BC0),
      onTap: null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DbtRecordTitle(row.vlcName),
          const SizedBox(height: 4),
          DbtRecordDetail(
            icon: Icons.schedule_outlined,
            text: '$shift · ${row.vlcCodeUploader}',
          ),
          const SizedBox(height: 10),
          DbtTextInput(
            controller: _qty,
            label: l10n.qty,
            enabled: widget.enabled,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: (v) => widget.onChanged(v, null, null),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DbtTextInput(
                  controller: _fat,
                  label: l10n.fat,
                  enabled: widget.enabled,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (v) => widget.onChanged(null, v, null),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: DbtTextInput(
                  controller: _snf,
                  label: l10n.snf,
                  enabled: widget.enabled,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (v) => widget.onChanged(null, null, v),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/dbt_approve_providers.dart';
import '../widgets/dbt_entry_chrome.dart';
import '../widgets/dbt_entry_form_widgets.dart';

class DbtApproveScreen extends ConsumerWidget {
  const DbtApproveScreen({super.key, required this.args});

  final DbtApproveArgs args;

  Future<void> _pickFrom(
    BuildContext context,
    DbtApproveController controller,
  ) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year, now.month, 1),
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      await controller.selectFromDate(picked);
    }
  }

  Future<void> _onSubmit(
    BuildContext context,
    DbtApproveController controller,
    DbtApproveState state,
  ) async {
    final validation = controller.validateBeforeApprove();
    if (validation != null) {
      context.showSnackBar(validation, isError: true);
      return;
    }

    final l10n = AppLocalizations.of(context);
    final msg1 = state.message1.isNotEmpty
        ? state.message1
        : l10n.approveDbtConfirm;
    final ok1 = await _confirmDialog(context, msg1);
    if (ok1 != true || !context.mounted) return;

    final msg2 = state.message2.isNotEmpty
        ? state.message2
        : l10n.pleaseConfirmApproval;
    final ok2 = await _confirmDialog(context, msg2);
    if (ok2 != true || !context.mounted) return;

    await controller.approve();
  }

  Future<bool?> _confirmDialog(BuildContext context, String message) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(AppLocalizations.of(ctx).cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(AppLocalizations.of(ctx).approve),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dbtApproveControllerProvider(args));
    final controller = ref.read(dbtApproveControllerProvider(args).notifier);
    final locked = state.actionsLocked || state.isBusy;

    ref.listen<DbtApproveState>(dbtApproveControllerProvider(args), (
      prev,
      next,
    ) {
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
              title: l10n.menuApproveDbt,
              subtitle: '${args.vlcName} [${args.vlcCode}]',
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isBusy,
                  child: ListView(
                    padding: const EdgeInsets.only(bottom: 20),
                    children: [
                      Stack(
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
                              child: DbtSectionCard(
                                icon: Icons.date_range_outlined,
                                color: const Color(0xFF1E88E5),
                                title: l10n.date,
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: DbtFieldTile(
                                        icon: Icons.calendar_month_outlined,
                                        label: l10n.fromLabel,
                                        value: state.fromDate,
                                        placeholder: l10n.select,
                                        onTap: () =>
                                            _pickFrom(context, controller),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: DbtFieldTile(
                                        icon: Icons.event_available_outlined,
                                        label: l10n.toLabel,
                                        value: state.toDate,
                                        placeholder: l10n.select,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                        child: DbtCentered(
                          child: DbtSectionCard(
                            icon: Icons.water_drop_outlined,
                            color: const Color(0xFF00A99D),
                            title: l10n.qty,
                            child: Column(
                              children: [
                                DbtFieldTile(
                                  icon: Icons.warehouse_outlined,
                                  label: l10n.dcsQty,
                                  value: state.qty,
                                  placeholder: '0.0',
                                ),
                                const SizedBox(height: 10),
                                DbtFieldTile(
                                  icon: Icons.groups_2_outlined,
                                  label: 'MP Qty',
                                  value: state.mpQty,
                                  placeholder: '0.0',
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: DbtFieldTile(
                                        icon: Icons.trending_down_rounded,
                                        label: l10n.shortQty,
                                        value: state.upQty,
                                        placeholder: '0.0',
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: DbtFieldTile(
                                        icon: Icons.trending_up_rounded,
                                        label: 'Excess Qty',
                                        value: state.downQty,
                                        placeholder: '0.0',
                                        valueColor: state.downQtyValue > 0
                                            ? Theme.of(
                                                context,
                                              ).colorScheme.error
                                            : null,
                                      ),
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
              ),
            ),
          ],
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.approve,
            icon: Icons.verified_outlined,
            onPressed: locked
                ? null
                : () => _onSubmit(context, controller, state),
          ),
        ),
      ),
    );
  }
}

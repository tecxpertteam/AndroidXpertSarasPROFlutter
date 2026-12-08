import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../utils/bmc_dcs_summary.dart';

/// Native top `table_layout` — Dispatch / DCS Qty / Own Qty / Balance.
class BmcDcsSummaryTable extends StatelessWidget {
  const BmcDcsSummaryTable({super.key, required this.summary});

  final BmcDcsSummaryTotals summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final border = BorderSide(color: theme.dividerColor.withValues(alpha: 0.7));

    Widget cell(
      String text, {
      bool header = false,
      bool emphasize = false,
      bool negative = false,
    }) {
      return Expanded(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
          decoration: BoxDecoration(
            border: Border(right: border, bottom: border),
            color: header
                ? AppColors.primary.withValues(alpha: 0.08)
                : emphasize
                ? AppColors.primary.withValues(alpha: 0.05)
                : null,
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: header || emphasize
                  ? FontWeight.w700
                  : FontWeight.w600,
              color: negative
                  ? AppColors.error
                  : header
                  ? AppColors.primary
                  : theme.colorScheme.onSurface,
              fontSize: header ? 11 : 12,
            ),
          ),
        ),
      );
    }

    Widget row(
      String type,
      String qty,
      String fat,
      String snf, {
      bool emphasize = false,
      bool negativeQty = false,
    }) {
      return Row(
        children: [
          cell(type, emphasize: emphasize),
          cell(qty, emphasize: emphasize, negative: negativeQty),
          cell(fat, emphasize: emphasize),
          cell(snf, emphasize: emphasize),
        ],
      );
    }

    final balanceNegative = summary.balanceQty < 0;

    return Material(
      color: theme.colorScheme.surface,
      elevation: 0.5,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: theme.dividerColor.withValues(alpha: 0.8)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Row(
              children: [
                cell(l10n.typeLabel, header: true),
                cell(l10n.qtyKg, header: true),
                cell(l10n.fatKg, header: true),
                cell(l10n.snfKg, header: true),
              ],
            ),
            row(
              l10n.dispatch,
              BmcDcsSummaryTotals.qtyLabel(summary.dispatchQty),
              BmcDcsSummaryTotals.kgLabel(summary.dispatchFat),
              BmcDcsSummaryTotals.kgLabel(summary.dispatchSnf),
            ),
            row(
              l10n.dcsQty,
              BmcDcsSummaryTotals.qtyLabel(summary.dcsQty),
              BmcDcsSummaryTotals.kgLabel(summary.dcsFat),
              BmcDcsSummaryTotals.kgLabel(summary.dcsSnf),
            ),
            row(
              l10n.ownQty,
              BmcDcsSummaryTotals.qtyLabel(summary.ownQty),
              '—',
              '—',
            ),
            row(
              l10n.balance,
              BmcDcsSummaryTotals.qtyLabel(summary.balanceQty),
              BmcDcsSummaryTotals.kgLabel(summary.balanceFat),
              BmcDcsSummaryTotals.kgLabel(summary.balanceSnf),
              emphasize: true,
              negativeQty: balanceNegative,
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import 'dbt_entry_chrome.dart';

/// One figure of a [DbtTotalsCard].
class DbtStat {
  const DbtStat({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
}

/// Card of headline figures, three to a line, with an optional chip beside
/// the title.
class DbtTotalsCard extends StatelessWidget {
  const DbtTotalsCard({
    super.key,
    required this.title,
    required this.stats,
    this.badge,
  });

  static const _perRow = 3;

  final String title;
  final List<DbtStat> stats;

  /// Chip text beside the title. Hidden when null.
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final titleColor = isDark
        ? theme.colorScheme.onSurface
        : AppColors.brandDarkBlue;
    final divider = Container(
      width: 1,
      height: 44,
      color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6),
    );

    return DbtCard(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: titleColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              if (badge != null) ...[
                const SizedBox(width: 8),
                Expanded(
                  // Keeps the chip against the card's end edge.
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.brandBlue.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        badge!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.labelMedium?.copyWith(
                          color: dbtAccentBlue(context),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          for (var start = 0; start < stats.length; start += _perRow) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                for (var i = start; i < start + _perRow; i++) ...[
                  if (i > start) divider,
                  // A short last line keeps its columns under the ones above.
                  Expanded(
                    child: i < stats.length
                        ? _StatCell(stat: stats[i])
                        : const SizedBox.shrink(),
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

class _StatCell extends StatelessWidget {
  const _StatCell({required this.stat});

  final DbtStat stat;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: Column(
        children: [
          DbtIconTile(icon: stat.icon, color: stat.color),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              stat.value,
              maxLines: 1,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            stat.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

/// Totals card for DBT screens: farmers, qty and amount.
class DbtEntrySummaryCard extends StatelessWidget {
  const DbtEntrySummaryCard({
    super.key,
    required this.farmers,
    required this.qty,
    required this.amount,
    this.title,
    this.badge,
  });

  final String farmers;
  final String qty;
  final String amount;

  /// Heading; "Summary" when null.
  final String? title;

  /// Chip text beside the title, e.g. the billed qty. Hidden when null.
  final String? badge;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DbtTotalsCard(
      title: title ?? l10n.summary,
      badge: badge,
      stats: [
        DbtStat(
          icon: Icons.groups_2_outlined,
          color: const Color(0xFF1E88E5),
          label: l10n.farmerCount,
          value: farmers,
        ),
        DbtStat(
          icon: Icons.water_drop_outlined,
          color: const Color(0xFF00A99D),
          label: l10n.qty,
          value: qty,
        ),
        DbtStat(
          icon: Icons.currency_rupee_rounded,
          color: const Color(0xFFF57C00),
          label: l10n.amount,
          value: '₹ $amount',
        ),
      ],
    );
  }
}

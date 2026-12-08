import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'dbt_entry_chrome.dart';

/// List card: tinted icon and [child]. With an [onTap] it is tappable and
/// shows a chevron; without one it is a plain read-only row.
class DbtRecordCard extends StatelessWidget {
  const DbtRecordCard({
    super.key,
    required this.icon,
    required this.color,
    required this.onTap,
    required this.child,
  });

  final IconData icon;
  final Color color;
  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Material(
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: scheme.outlineVariant.withValues(alpha: isDark ? 0.5 : 0.6),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.fromLTRB(12, 12, onTap == null ? 12 : 8, 12),
          child: Row(
            children: [
              DbtIconTile(icon: icon, color: color, size: 42),
              const SizedBox(width: 12),
              Expanded(child: child),
              if (onTap != null) ...[
                const SizedBox(width: 4),
                Icon(
                  Icons.chevron_right_rounded,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Bold first line of a [DbtRecordCard].
class DbtRecordTitle extends StatelessWidget {
  const DbtRecordTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: Theme.of(
        context,
      ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
    );
  }
}

/// Small icon + text line inside a [DbtRecordCard].
///
/// Fills the available width by default; set [shrink] to size it to its text,
/// e.g. inside a [DbtRecordFooter].
class DbtRecordDetail extends StatelessWidget {
  const DbtRecordDetail({
    super.key,
    required this.icon,
    required this.text,
    this.shrink = false,
  });

  final IconData icon;
  final String text;
  final bool shrink;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.onSurfaceVariant;
    final style = theme.textTheme.bodySmall?.copyWith(color: color);
    final label = Text(
      text,
      maxLines: shrink ? 1 : 2,
      overflow: TextOverflow.ellipsis,
      style: style,
    );

    return Row(
      mainAxisSize: shrink ? MainAxisSize.min : MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(icon, size: 14, color: color),
        ),
        const SizedBox(width: 6),
        if (shrink) Flexible(child: label) else Expanded(child: label),
      ],
    );
  }
}

/// Puts [children] on one line, spread to both edges. On narrow screens the
/// ones that do not fit drop to the next line instead of being cut off.
class DbtRecordFooter extends StatelessWidget {
  const DbtRecordFooter({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 6,
        children: children,
      ),
    );
  }
}

/// Tinted pill showing a grey [label] and a bold [value].
class DbtValuePill extends StatelessWidget {
  const DbtValuePill({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.brandBlue.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$label  ',
              style: TextStyle(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
            TextSpan(text: value),
          ],
        ),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelLarge?.copyWith(
          color: dbtAccentBlue(context),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Small status label: green when [positive], red otherwise.
class DbtStatusChip extends StatelessWidget {
  const DbtStatusChip({super.key, required this.label, required this.positive});

  final String label;
  final bool positive;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final color = positive
        ? (isDark ? const Color(0xFF81C784) : const Color(0xFF2E7D32))
        : (isDark ? const Color(0xFFEF9A9A) : const Color(0xFFC62828));

    return Container(
      constraints: const BoxConstraints(maxWidth: 150),
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: isDark ? 0.18 : 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.labelMedium?.copyWith(
          color: color,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Centred icon + message for a list with nothing to show.
class DbtEmptyState extends StatelessWidget {
  const DbtEmptyState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(32, 24, 32, 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DbtIconTile(
            icon: Icons.inbox_outlined,
            color: dbtAccentBlue(context),
            size: 64,
          ),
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

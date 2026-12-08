import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';

/// Section chrome used across BMC Collection Entry.
class BmcDcsSection extends StatelessWidget {
  const BmcDcsSection({
    super.key,
    required this.title,
    required this.child,
    this.trailing,
    this.subtitle,
    this.icon,
    this.color,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget child;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final accent = color ?? dbtAccentBlue(context);
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: DbtCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                if (icon != null) ...[
                  DbtIconTile(icon: icon!, color: accent, size: 32),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? theme.colorScheme.onSurface
                              : AppColors.brandDarkBlue,
                        ),
                      ),
                      if (subtitle?.trim().isNotEmpty ?? false)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            subtitle!,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                ?trailing,
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class BmcDcsTextField extends StatelessWidget {
  const BmcDcsTextField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.keyboard,
    this.readOnly = false,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final bool readOnly;
  final TextInputType? keyboard;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      key: ValueKey('$label-$value-$enabled-$readOnly'),
      initialValue: value,
      enabled: enabled && !readOnly,
      readOnly: readOnly,
      keyboardType: keyboard,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        filled: readOnly || !enabled,
        fillColor: (readOnly || !enabled)
            ? Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest.withValues(alpha: 0.45)
            : null,
      ),
      onChanged: enabled && !readOnly ? onChanged : null,
    );
  }
}

class BmcDcsPickerField extends StatelessWidget {
  const BmcDcsPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.enabled,
    required this.onTap,
    this.icon = Icons.arrow_drop_down,
    this.placeholder,
  });

  final String label;
  final String value;
  final bool enabled;
  final VoidCallback onTap;
  final IconData icon;
  final String? placeholder;

  @override
  Widget build(BuildContext context) {
    final empty = value.trim().isEmpty;
    final display = empty ? (placeholder ?? '') : value;
    final theme = Theme.of(context);
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(8),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: enabled
                  ? AppColors.brandBlue.withValues(alpha: 0.45)
                  : theme.colorScheme.outlineVariant,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(
              color: AppColors.brandBlue.withValues(alpha: 0.45),
            ),
          ),
          contentPadding: const EdgeInsets.fromLTRB(14, 16, 8, 16),
          filled: !enabled,
          fillColor: !enabled
              ? theme.colorScheme.surfaceContainerHighest.withValues(
                  alpha: 0.45,
                )
              : null,
          suffixIcon: Icon(
            icon,
            color: enabled ? dbtAccentBlue(context) : theme.disabledColor,
          ),
        ),
        child: Text(
          display,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: empty
              ? theme.textTheme.bodyLarge?.copyWith(color: theme.hintColor)
              : theme.textTheme.bodyLarge,
        ),
      ),
    );
  }
}

/// Compact Qty / FAT / SNF (optional 4th) row.
class BmcDcsMetricRow extends StatelessWidget {
  const BmcDcsMetricRow({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(child: children[i]),
        ],
      ],
    );
  }
}

class BmcDcsShiftBlock extends StatelessWidget {
  const BmcDcsShiftBlock({
    super.key,
    required this.shiftLabel,
    required this.qty,
    required this.fat,
    required this.snf,
    required this.enabled,
    required this.onQty,
    required this.onFat,
    required this.onSnf,
    required this.qtyLabel,
    required this.fatLabel,
    required this.snfLabel,
  });

  final String shiftLabel;
  final String qty;
  final String fat;
  final String snf;
  final bool enabled;
  final ValueChanged<String> onQty;
  final ValueChanged<String> onFat;
  final ValueChanged<String> onSnf;
  final String qtyLabel;
  final String fatLabel;
  final String snfLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          shiftLabel,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 6),
        BmcDcsMetricRow(
          children: [
            BmcDcsTextField(
              label: qtyLabel,
              value: qty,
              enabled: enabled,
              keyboard: const TextInputType.numberWithOptions(decimal: true),
              onChanged: onQty,
            ),
            BmcDcsTextField(
              label: fatLabel,
              value: fat,
              enabled: enabled,
              keyboard: const TextInputType.numberWithOptions(decimal: true),
              onChanged: onFat,
            ),
            BmcDcsTextField(
              label: snfLabel,
              value: snf,
              enabled: enabled,
              keyboard: const TextInputType.numberWithOptions(decimal: true),
              onChanged: onSnf,
            ),
          ],
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';
import 'dbt_entry_chrome.dart';

/// Keeps DBT forms readable on tablets; phones use the full width.
const kDbtMaxContentWidth = 640.0;

/// Centres [child] and caps it at [kDbtMaxContentWidth].
class DbtCentered extends StatelessWidget {
  const DbtCentered({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: kDbtMaxContentWidth),
        child: child,
      ),
    );
  }
}

/// Card with an icon + title row above its content.
class DbtSectionCard extends StatelessWidget {
  const DbtSectionCard({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final Color color;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DbtCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              DbtIconTile(icon: icon, color: color, size: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: isDark
                        ? theme.colorScheme.onSurface
                        : AppColors.brandDarkBlue,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Labelled value box. Tappable when [onTap] is set, otherwise read-only.
class DbtFieldTile extends StatelessWidget {
  const DbtFieldTile({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.placeholder,
    this.onTap,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String? value;
  final String placeholder;
  final VoidCallback? onTap;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final hasValue = value != null && value!.trim().isNotEmpty;
    final tappable = onTap != null;

    return Material(
      color: tappable
          ? scheme.surface
          : scheme.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: tappable
              ? AppColors.brandBlue.withValues(alpha: 0.45)
              : scheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 10, 10),
          // Label row above the value, so the value gets the tile's full
          // width on narrow phones.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    icon,
                    size: 16,
                    color: tappable
                        ? dbtAccentBlue(context)
                        : scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  if (tappable)
                    Icon(
                      Icons.expand_more_rounded,
                      size: 18,
                      color: scheme.onSurfaceVariant,
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                hasValue ? value! : placeholder,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: hasValue
                      ? (valueColor ?? scheme.onSurface)
                      : scheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Tile that opens a picker. Shows the selected entry's [title] and
/// [subtitle], or [placeholder] when [selected] is false.
///
/// The circle shows the title's first letter, or [icon] when given. With no
/// [onTap] the tile is read-only.
class DbtSelectorTile extends StatelessWidget {
  const DbtSelectorTile({
    super.key,
    required this.selected,
    required this.title,
    required this.placeholder,
    required this.onTap,
    this.subtitle = '',
    this.icon,
    this.placeholderIcon = Icons.person_search_outlined,
  });

  final bool selected;
  final String title;
  final String subtitle;
  final String placeholder;
  final IconData? icon;
  final IconData placeholderIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final accent = dbtAccentBlue(context);
    final tappable = onTap != null;
    final showInitial = selected && icon == null && title.isNotEmpty;

    return Material(
      color: tappable
          ? scheme.surface
          : scheme.surfaceContainerHighest.withValues(alpha: 0.45),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: tappable
              ? AppColors.brandBlue.withValues(alpha: 0.45)
              : scheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: AppColors.brandBlue.withValues(alpha: 0.14),
                child: showInitial
                    ? Text(
                        title[0].toUpperCase(),
                        style: TextStyle(
                          color: accent,
                          fontWeight: FontWeight.w700,
                        ),
                      )
                    : Icon(
                        selected ? (icon ?? placeholderIcon) : placeholderIcon,
                        color: accent,
                        size: 22,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: selected
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title.isEmpty ? subtitle : title,
                            // Long product names stay readable when the
                            // tile is read-only.
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          if (title.isNotEmpty && subtitle.isNotEmpty)
                            Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                              ),
                            ),
                        ],
                      )
                    : Text(
                        placeholder,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
              if (tappable)
                Icon(Icons.expand_more_rounded, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

/// Text box that sits next to [DbtFieldTile]s: label always on top, bold
/// value, greyed when disabled.
class DbtTextInput extends StatelessWidget {
  const DbtTextInput({
    super.key,
    required this.controller,
    required this.label,
    required this.onChanged,
    this.enabled = true,
    this.keyboardType,
    this.inputFormatters,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.maxLength,
    this.hintText,
    this.minLines,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final TextCapitalization textCapitalization;
  final int? maxLength;
  final String? hintText;
  final int? minLines;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return TextField(
      controller: controller,
      enabled: enabled,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      textInputAction: textInputAction,
      textCapitalization: textCapitalization,
      maxLength: maxLength,
      minLines: minLines,
      maxLines: maxLines,
      // Explicit colour so a disabled value stays readable.
      style: theme.textTheme.titleSmall?.copyWith(
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      decoration: InputDecoration(
        labelText: label,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 18,
        ),
        counterText: '',
        hintText: hintText,
        fillColor: enabled
            ? null
            : scheme.surfaceContainerHighest.withValues(alpha: 0.45),
      ),
      onChanged: onChanged,
    );
  }
}

/// One option of a [DbtSegmentedChoice].
class DbtChoice {
  const DbtChoice({required this.value, required this.label, this.icon});

  final String value;
  final String label;
  final IconData? icon;
}

/// Pick-one control: equal-width segments for up to three options, wrapping
/// chips for more.
class DbtSegmentedChoice extends StatelessWidget {
  const DbtSegmentedChoice({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  final List<DbtChoice> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final segments = [
      for (final option in options)
        _Segment(
          option: option,
          selected: option.value == selected,
          onTap: () => onSelected(option.value),
        ),
    ];

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: options.length <= 3
          ? Row(
              children: [
                for (final segment in segments) Expanded(child: segment),
              ],
            )
          : Wrap(spacing: 4, runSpacing: 4, children: segments),
    );
  }
}

class _Segment extends StatelessWidget {
  const _Segment({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final DbtChoice option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final foreground = selected
        ? Colors.white
        : theme.colorScheme.onSurfaceVariant;

    return Semantics(
      button: true,
      selected: selected,
      child: Material(
        color: selected ? AppColors.brandBlue : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          // Tapping the current choice does nothing.
          onTap: selected ? null : onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40, minWidth: 64),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (option.icon != null) ...[
                    Icon(option.icon, size: 18, color: foreground),
                    const SizedBox(width: 6),
                  ],
                  Flexible(
                    child: Text(
                      option.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: foreground,
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Small caption above a control inside a card.
class DbtFieldLabel extends StatelessWidget {
  const DbtFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 2, bottom: 6),
      child: Text(
        text,
        style: theme.textTheme.labelMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

/// List heading: accent bar, title and an optional count chip.
class DbtSectionTitle extends StatelessWidget {
  const DbtSectionTitle({super.key, required this.title, this.count});

  final String title;
  final String? count;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Row(
      children: [
        Container(
          width: 4,
          height: 18,
          decoration: BoxDecoration(
            color: AppColors.brandBlue,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isDark
                  ? theme.colorScheme.onSurface
                  : AppColors.brandDarkBlue,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        if (count != null) ...[
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.brandBlue.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              count!,
              style: theme.textTheme.labelMedium?.copyWith(
                color: dbtAccentBlue(context),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Red notice shown while the payment cycle is locked.
class DbtLockedBanner extends StatelessWidget {
  const DbtLockedBanner({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: scheme.errorContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_outline_rounded, color: scheme.onErrorContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: scheme.onErrorContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Bottom bar that holds a screen's main actions.
///
/// Use it as the Scaffold's `bottomNavigationBar`, so snack bars appear above
/// the buttons instead of over them. It lifts itself above the keyboard.
class DbtActionBar extends StatelessWidget {
  const DbtActionBar({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border(
            top: BorderSide(
              color: scheme.outlineVariant.withValues(alpha: 0.5),
            ),
          ),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: AppColors.brandDarkBlue.withValues(alpha: 0.06),
                    blurRadius: 12,
                    offset: const Offset(0, -4),
                  ),
                ],
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
            // heightFactor keeps the bar as tall as its buttons; a plain
            // Center would fill the whole screen in bottomNavigationBar.
            child: Center(
              heightFactor: 1,
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: kDbtMaxContentWidth,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Height shared by the action-bar buttons.
const kDbtActionButtonSize = Size.fromHeight(50);

/// Outlined red Delete button for the action bar.
class DbtDeleteButton extends StatelessWidget {
  const DbtDeleteButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.delete_outline_rounded, size: 20),
      label: Text(
        label,
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.fade,
      ),
      style: OutlinedButton.styleFrom(
        minimumSize: kDbtActionButtonSize,
        foregroundColor: scheme.error,
        side: BorderSide(
          color: onPressed == null
              ? scheme.outlineVariant
              : scheme.error.withValues(alpha: 0.6),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

/// Filled brand-blue button for a screen's main action.
class DbtPrimaryButton extends StatelessWidget {
  const DbtPrimaryButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 20),
      label: Text(
        label,
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.fade,
      ),
      // Explicit colours: the dark theme's onPrimary is too dark to read on
      // the brand blue.
      style: FilledButton.styleFrom(
        minimumSize: kDbtActionButtonSize,
        backgroundColor: AppColors.brandBlue,
        foregroundColor: Colors.white,
      ),
    );
  }
}

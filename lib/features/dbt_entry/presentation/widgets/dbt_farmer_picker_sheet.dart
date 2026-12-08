import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/dbt_entry_models.dart';
import 'dbt_entry_chrome.dart';

/// One row of a [showDbtOptionPicker] sheet.
class DbtPickerOption<T> {
  const DbtPickerOption({
    required this.value,
    required this.title,
    this.subtitle = '',
    this.searchTerms = const [],
  });

  final T value;
  final String title;
  final String subtitle;

  /// Extra text the search matches, besides [title].
  final List<String> searchTerms;

  bool matches(String lowerCaseQuery) {
    return title.toLowerCase().contains(lowerCaseQuery) ||
        searchTerms.any((t) => t.toLowerCase().contains(lowerCaseQuery));
  }
}

/// Searchable pick-one list in a bottom sheet. Returns the picked option's
/// value, or null when dismissed.
///
/// Rows show the title's first letter in a circle, or [icon] when given.
Future<T?> showDbtOptionPicker<T>({
  required BuildContext context,
  required String title,
  required String searchHint,
  required String emptyText,
  required List<DbtPickerOption<T>> options,
  T? selected,
  IconData? icon,
}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => _OptionPickerSheet<T>(
      title: title,
      searchHint: searchHint,
      emptyText: emptyText,
      options: options,
      selected: selected,
      icon: icon,
    ),
  );
}

/// The code shown and searched for a farmer.
typedef DbtFarmerCodeOf = String? Function(MpDataItem farmer);

String? _uploaderCode(MpDataItem farmer) => farmer.mpCodeVlcUploader;

/// Searchable farmer list in a bottom sheet. Returns the picked farmer, or
/// null when dismissed. [codeOf] defaults to the farmer's uploader code.
Future<MpDataItem?> showDbtFarmerPicker({
  required BuildContext context,
  required List<MpDataItem> farmers,
  MpDataItem? selected,
  DbtFarmerCodeOf codeOf = _uploaderCode,
}) {
  final l10n = AppLocalizations.of(context);
  return showDbtOptionPicker<MpDataItem>(
    context: context,
    title: l10n.selectFarmer,
    searchHint: l10n.searchFarmer,
    emptyText: l10n.noFarmersFound,
    selected: selected,
    options: [
      for (final farmer in farmers)
        dbtFarmerOption(
          value: farmer,
          name: farmer.mpName,
          code: codeOf(farmer),
          fatherName: farmer.fatherName,
        ),
    ],
  );
}

/// Picker row for a farmer: name on top, "code · father name" below, all
/// three searchable.
DbtPickerOption<T> dbtFarmerOption<T>({
  required T value,
  required String? name,
  required String? code,
  String? fatherName,
}) {
  final cleanName = (name ?? '').trim();
  final cleanCode = (code ?? '').trim();
  final father = (fatherName ?? '').trim();
  return DbtPickerOption<T>(
    value: value,
    title: cleanName.isEmpty ? cleanCode : cleanName,
    subtitle: [cleanCode, father].where((s) => s.isNotEmpty).join(' · '),
    searchTerms: [cleanCode, father],
  );
}

class _OptionPickerSheet<T> extends StatefulWidget {
  const _OptionPickerSheet({
    required this.title,
    required this.searchHint,
    required this.emptyText,
    required this.options,
    required this.selected,
    required this.icon,
  });

  final String title;
  final String searchHint;
  final String emptyText;
  final List<DbtPickerOption<T>> options;
  final T? selected;
  final IconData? icon;

  @override
  State<_OptionPickerSheet<T>> createState() => _OptionPickerSheetState<T>();
}

class _OptionPickerSheetState<T> extends State<_OptionPickerSheet<T>> {
  final _search = TextEditingController();
  late List<DbtPickerOption<T>> _filtered = widget.options;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _onQuery(String raw) {
    final query = raw.trim().toLowerCase();
    setState(() {
      _filtered = query.isEmpty
          ? widget.options
          : widget.options.where((o) => o.matches(query)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FractionallySizedBox(
      heightFactor: 0.85,
      child: Padding(
        // Keeps the list above the keyboard while searching.
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      widget.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Text(
                    '${_filtered.length} / ${widget.options.length}',
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: TextField(
                controller: _search,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: widget.searchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  isDense: true,
                ),
                onChanged: _onQuery,
              ),
            ),
            Expanded(
              child: _filtered.isEmpty
                  ? Center(
                      child: Text(
                        widget.emptyText,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 12),
                      itemCount: _filtered.length,
                      itemBuilder: (context, index) {
                        final option = _filtered[index];
                        return _OptionTile(
                          title: option.title,
                          subtitle: option.subtitle,
                          icon: widget.icon,
                          selected: option.value == widget.selected,
                          onTap: () => Navigator.of(context).pop(option.value),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final accent = dbtAccentBlue(context);

    return ListTile(
      selected: selected,
      selectedColor: accent,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: CircleAvatar(
        backgroundColor: AppColors.brandBlue.withValues(alpha: 0.14),
        child: icon != null
            ? Icon(icon, color: accent, size: 20)
            : Text(
                title.isEmpty ? '?' : title[0].toUpperCase(),
                style: TextStyle(color: accent, fontWeight: FontWeight.w700),
              ),
      ),
      title: Text(
        title,
        // Two lines, so names that differ only at the end can be told apart.
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
      subtitle: subtitle.isEmpty
          ? null
          : Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      trailing: selected
          ? Icon(Icons.check_circle_rounded, color: accent)
          : null,
      onTap: onTap,
    );
  }
}

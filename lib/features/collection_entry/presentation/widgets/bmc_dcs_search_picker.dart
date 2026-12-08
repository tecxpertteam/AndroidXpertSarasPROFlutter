import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';

/// Generic searchable single-select dialog used for tanker / route pickers.
Future<T?> showBmcSearchPicker<T>({
  required BuildContext context,
  required String title,
  required String searchHint,
  required List<T> items,
  required String Function(T item) labelOf,
  String Function(T item)? subtitleOf,
  bool Function(T item)? isSelected,
  String Function(T item)? searchTextOf,
}) {
  return showDialog<T>(
    context: context,
    builder: (ctx) => _BmcSearchPickerDialog<T>(
      title: title,
      searchHint: searchHint,
      items: items,
      labelOf: labelOf,
      subtitleOf: subtitleOf,
      isSelected: isSelected,
      searchTextOf: searchTextOf,
    ),
  );
}

class _BmcSearchPickerDialog<T> extends StatefulWidget {
  const _BmcSearchPickerDialog({
    required this.title,
    required this.searchHint,
    required this.items,
    required this.labelOf,
    this.subtitleOf,
    this.isSelected,
    this.searchTextOf,
  });

  final String title;
  final String searchHint;
  final List<T> items;
  final String Function(T item) labelOf;
  final String Function(T item)? subtitleOf;
  final bool Function(T item)? isSelected;
  final String Function(T item)? searchTextOf;

  @override
  State<_BmcSearchPickerDialog<T>> createState() =>
      _BmcSearchPickerDialogState<T>();
}

class _BmcSearchPickerDialogState<T> extends State<_BmcSearchPickerDialog<T>> {
  late List<T> _filtered;
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filtered = List<T>.from(widget.items);
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _onQuery(String raw) {
    final query = raw.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filtered = List<T>.from(widget.items);
        return;
      }
      _filtered = widget.items.where((item) {
        final primary = widget.labelOf(item).toLowerCase();
        final extra = (widget.searchTextOf ?? widget.subtitleOf)?.call(item);
        return primary.contains(query) ||
            (extra?.toLowerCase().contains(query) ?? false);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(widget.title),
      content: SizedBox(
        width: double.maxFinite,
        height: 400,
        child: Column(
          children: [
            TextField(
              controller: _search,
              autofocus: true,
              decoration: InputDecoration(
                hintText: widget.searchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
                isDense: true,
              ),
              onChanged: _onQuery,
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${_filtered.length} / ${widget.items.length}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
              ),
            ),
            const SizedBox(height: 4),
            Expanded(
              child: _filtered.isEmpty
                  ? Center(child: Text(l10n.noDataFound))
                  : ListView.separated(
                      itemCount: _filtered.length,
                      separatorBuilder: (_, _) => const Divider(height: 1),
                      itemBuilder: (context, index) {
                        final item = _filtered[index];
                        final selected = widget.isSelected?.call(item) ?? false;
                        final subtitle = widget.subtitleOf?.call(item);
                        return ListTile(
                          dense: true,
                          selected: selected,
                          title: Text(widget.labelOf(item)),
                          subtitle:
                              (subtitle == null || subtitle.trim().isEmpty)
                              ? null
                              : Text(subtitle),
                          trailing: selected
                              ? Icon(Icons.check, color: scheme.primary)
                              : null,
                          onTap: () => Navigator.of(context).pop(item),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}

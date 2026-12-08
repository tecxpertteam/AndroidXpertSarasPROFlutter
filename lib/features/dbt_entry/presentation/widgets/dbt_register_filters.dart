import 'package:flutter/material.dart';

import '../../../../core/utils/date_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../farmer_collection_report/data/models/farmer_collection_models.dart';
import 'dbt_entry_form_widgets.dart';
import 'dbt_farmer_picker_sheet.dart';

/// From / To date tiles of a register filter. Each opens a date picker and
/// reports the picked day.
class DbtDateRangeRow extends StatelessWidget {
  const DbtDateRangeRow({
    super.key,
    required this.fromDate,
    required this.toDate,
    required this.onFromPicked,
    required this.onToPicked,
    this.canPickTo,
  });

  /// Dates in the API format, or null when not chosen yet.
  final String? fromDate;
  final String? toDate;
  final ValueChanged<DateTime> onFromPicked;
  final ValueChanged<DateTime> onToPicked;

  /// Asked when the To tile is tapped. Return false to keep the picker
  /// closed, e.g. after telling the user why the date cannot be changed.
  final bool Function()? canPickTo;

  Future<void> _pick(
    BuildContext context,
    String? current,
    ValueChanged<DateTime> onPicked,
  ) async {
    final initial = AppDateUtils.tryParseApi(current) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 5),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) onPicked(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      children: [
        Expanded(
          child: DbtFieldTile(
            icon: Icons.calendar_month_outlined,
            label: l10n.fromLabel,
            value: fromDate,
            placeholder: l10n.select,
            onTap: () => _pick(context, fromDate, onFromPicked),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: DbtFieldTile(
            icon: Icons.event_available_outlined,
            label: l10n.toLabel,
            value: toDate,
            placeholder: l10n.select,
            onTap: () {
              if (canPickTo != null && !canPickTo!()) return;
              _pick(context, toDate, onToPicked);
            },
          ),
        ),
      ],
    );
  }
}

/// Farmer filter of a register: shows "ALL" or the chosen farmer and opens a
/// searchable list with "ALL" first.
class DbtFarmerFilterTile extends StatelessWidget {
  const DbtFarmerFilterTile({
    super.key,
    required this.farmers,
    required this.selectedCode,
    required this.onSelected,
    this.allValue = allCode,
  });

  /// Usual code for "every farmer".
  static const allCode = 'ALL';

  final List<FarmerCollMpItem> farmers;
  final String selectedCode;
  final ValueChanged<String> onSelected;

  /// What [selectedCode] holds, and [onSelected] reports, for "every farmer".
  final String allValue;

  static String _codeOf(FarmerCollMpItem farmer) {
    return farmer.mpCodeVlcUploader ?? farmer.mpCode ?? '';
  }

  /// The server's farmer list carries its own "ALL" row; the tile adds a
  /// translated one, so that row is left out.
  static bool _isAllRow(FarmerCollMpItem farmer) {
    return (farmer.mpName ?? '').trim().toUpperCase() == allCode;
  }

  Future<void> _pick(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.selectFarmer,
      searchHint: l10n.searchFarmer,
      emptyText: l10n.noFarmersFound,
      selected: selectedCode,
      options: [
        DbtPickerOption(value: allValue, title: l10n.all),
        for (final farmer in farmers)
          if (!_isAllRow(farmer))
            dbtFarmerOption(
              value: _codeOf(farmer),
              name: farmer.mpName,
              code: _codeOf(farmer),
              fatherName: farmer.fatherName,
            ),
      ],
    );
    if (picked != null) onSelected(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final all = selectedCode == allValue;
    final farmer = all
        ? null
        : farmers
              .where((f) => !_isAllRow(f) && _codeOf(f) == selectedCode)
              .firstOrNull;

    return DbtSelectorTile(
      selected: true,
      title: all ? l10n.all : (farmer?.mpName ?? '').trim(),
      subtitle: all ? '' : selectedCode,
      icon: all ? Icons.groups_2_outlined : null,
      placeholder: l10n.selectFarmer,
      onTap: () => _pick(context),
    );
  }
}

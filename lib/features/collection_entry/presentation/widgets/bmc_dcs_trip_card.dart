import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../l10n/app_localizations.dart';
import '../../data/models/collection_entry_models.dart';
import '../providers/bmc_dcs_collection_providers.dart';
import '../utils/bmc_dcs_summary.dart';
import 'bmc_dcs_form_fields.dart';

class BmcDcsTripCard extends StatelessWidget {
  const BmcDcsTripCard({
    super.key,
    required this.index,
    required this.trip,
    required this.state,
    required this.locked,
    required this.onPickRoute,
    required this.onPickTanker,
    required this.onRemove,
    required this.onChanged,
    required this.onSiloSelected,
    required this.onGazeReading,
  });

  final int index;
  final EditableTrip trip;
  final BmcDcsCollectionState state;
  final bool locked;
  final VoidCallback onPickRoute;
  final VoidCallback onPickTanker;
  final VoidCallback onRemove;
  final void Function(EditableTrip updated) onChanged;
  final void Function(BmcSiloOption? silo) onSiloSelected;
  final ValueChanged<String> onGazeReading;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tripLocked = locked || trip.isLocked;
    final route = findBmcRoute(state.routes, trip.routeCode);
    final routeLabel = bmcRouteLabel(
      route,
      fallback: trip.routeCode.isEmpty ? l10n.selectRoute : trip.routeCode,
    );

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: trip.isLocked
              ? AppColors.primary.withValues(alpha: 0.35)
              : theme.dividerColor.withValues(alpha: 0.75),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 8, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${l10n.trip} ${trip.tripNo.isEmpty ? index + 1 : trip.tripNo}'
                    '${trip.sampleNo.isEmpty ? '' : ' · ${l10n.sample} ${trip.sampleNo}'}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: AppColors.brandDarkBlue,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                if (trip.isLocked)
                  Chip(
                    visualDensity: VisualDensity.compact,
                    label: Text(l10n.locked),
                    avatar: const Icon(Icons.lock_outline, size: 16),
                  ),
                if (!tripLocked)
                  IconButton(
                    tooltip: l10n.delete,
                    onPressed: onRemove,
                    icon: const Icon(Icons.delete_outline),
                  ),
              ],
            ),
            const SizedBox(height: 8),
            BmcDcsPickerField(
              label: l10n.route,
              value: routeLabel,
              enabled: !tripLocked,
              icon: Icons.route_outlined,
              placeholder: l10n.selectRoute,
              onTap: onPickRoute,
            ),
            const SizedBox(height: 8),
            BmcDcsPickerField(
              label: l10n.vehicleNo,
              value: trip.vehicleNo,
              enabled: !tripLocked,
              icon: Icons.local_shipping_outlined,
              placeholder: l10n.selectTanker,
              onTap: onPickTanker,
            ),
            const SizedBox(height: 8),
            BmcDcsMetricRow(
              children: [
                BmcDcsTextField(
                  label: l10n.tripNo,
                  value: trip.tripNo,
                  readOnly: true,
                  onChanged: (_) {},
                ),
                BmcDcsTextField(
                  label: l10n.sampleNo,
                  value: trip.sampleNo,
                  readOnly: true,
                  onChanged: (_) {},
                ),
              ],
            ),
            if (state.gaugeMode) ...[
              const SizedBox(height: 8),
              DropdownMenu<String>(
                key: ValueKey(
                  'silo-$index-${trip.siloCapacity}-${trip.gazeReadingCode}',
                ),
                initialSelection: trip.siloCapacity.isEmpty
                    ? null
                    : trip.siloCapacity,
                enabled: !tripLocked,
                label: Text(l10n.silo),
                expandedInsets: EdgeInsets.zero,
                dropdownMenuEntries: state.silos
                    .map(
                      (s) => DropdownMenuEntry(
                        value: s.siloCapacity,
                        label: s.label,
                      ),
                    )
                    .toList(),
                onSelected: (capacity) {
                  final silo = state.silos
                      .where((s) => s.siloCapacity == capacity)
                      .firstOrNull;
                  onSiloSelected(silo);
                },
              ),
              const SizedBox(height: 8),
              BmcDcsMetricRow(
                children: [
                  BmcDcsTextField(
                    label: l10n.gazeReadingCode,
                    value: trip.gazeReadingCode,
                    readOnly: true,
                    onChanged: (_) {},
                  ),
                  BmcDcsTextField(
                    label: l10n.gazeReading,
                    value: trip.gazeReading,
                    enabled: !tripLocked,
                    keyboard: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    onChanged: onGazeReading,
                  ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            BmcDcsMetricRow(
              children: [
                BmcDcsTextField(
                  label: l10n.qty,
                  value: trip.qty,
                  enabled: !tripLocked && !state.gaugeMode,
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (v) => onChanged(trip.copyWith(qty: v)),
                ),
                BmcDcsTextField(
                  label: l10n.fat,
                  value: trip.fat,
                  enabled: !tripLocked,
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (v) => onChanged(trip.copyWith(fat: v)),
                ),
                BmcDcsTextField(
                  label: l10n.snf,
                  value: trip.snf,
                  enabled: !tripLocked,
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (v) => onChanged(trip.copyWith(snf: v)),
                ),
                BmcDcsTextField(
                  label: l10n.temp,
                  value: trip.temp,
                  enabled: !tripLocked,
                  keyboard: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  onChanged: (v) => onChanged(trip.copyWith(temp: v)),
                ),
              ],
            ),
            if (trip.qty.trim().isNotEmpty &&
                (trip.fat.trim().isNotEmpty || trip.snf.trim().isNotEmpty))
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${l10n.fatKg}: ${trip.fatKg.toStringAsFixed(2)}  ·  '
                  '${l10n.snfKg}: ${trip.snfKg.toStringAsFixed(2)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

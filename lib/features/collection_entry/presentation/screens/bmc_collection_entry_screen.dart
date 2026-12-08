import 'package:flutter/material.dart';
import '../../../../l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../providers/collection_entry_providers.dart';

class BmcCollectionEntryScreen extends ConsumerStatefulWidget {
  const BmcCollectionEntryScreen({super.key});

  @override
  ConsumerState<BmcCollectionEntryScreen> createState() =>
      _BmcCollectionEntryScreenState();
}

class _BmcCollectionEntryScreenState
    extends ConsumerState<BmcCollectionEntryScreen> {
  final _tanker = TextEditingController();
  final _trip = TextEditingController();
  final _qty = TextEditingController();
  final _fat = TextEditingController();
  final _snf = TextEditingController();
  final _temp = TextEditingController();

  @override
  void dispose() {
    _tanker.dispose();
    _trip.dispose();
    _qty.dispose();
    _fat.dispose();
    _snf.dispose();
    _temp.dispose();
    super.dispose();
  }

  void _syncControllers(BmcCollectionState state) {
    void sync(TextEditingController c, String value) {
      if (c.text != value) c.text = value;
    }

    sync(_tanker, state.tankerNo);
    sync(_trip, state.tripNo);
    sync(_qty, state.qty);
    sync(_fat, state.fat);
    sync(_snf, state.snf);
    sync(_temp, state.temp);
  }

  Future<void> _pickDate() async {
    final state = ref.read(bmcCollectionControllerProvider);
    final initial =
        AppDateUtils.tryParseApi(state.selectedDate) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 2),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) {
      ref.read(bmcCollectionControllerProvider.notifier).setDate(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(bmcCollectionControllerProvider);
    final controller = ref.read(bmcCollectionControllerProvider.notifier);
    final prefs = ref.watch(prefsServiceProvider);

    ref.listen<BmcCollectionState>(bmcCollectionControllerProvider, (
      prev,
      next,
    ) {
      _syncControllers(next);
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved) {
        // Keep screen open for next trip (native clears fields).
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.menuBmcEntry),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
            children: [
              Text(
                '${prefs.mccName} [${prefs.mccCodeVlcUploader}]',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: _pickDate,
                child: InputDecorator(
                  decoration: InputDecoration(
                    labelText: l10n.date,
                    border: OutlineInputBorder(),
                    isDense: true,
                    suffixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  child: Text(state.selectedDate ?? l10n.select),
                ),
              ),
              const SizedBox(height: 12),
              DropdownMenu<String>(
                initialSelection: state.routeCode.isEmpty
                    ? null
                    : state.routeCode,
                label: Text(l10n.route),
                expandedInsets: EdgeInsets.zero,
                dropdownMenuEntries: state.routes
                    .map(
                      (r) => DropdownMenuEntry(
                        value: r.code ?? '',
                        label: '${r.code ?? ''} - ${r.name ?? ''}',
                      ),
                    )
                    .toList(),
                onSelected: controller.selectRoute,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _tanker,
                decoration: InputDecoration(
                  labelText: l10n.tankerNo,
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                onChanged: (v) => controller.updateField(tankerNo: v),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _trip,
                decoration: InputDecoration(
                  labelText: l10n.tripNo,
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                keyboardType: TextInputType.number,
                onChanged: (v) => controller.updateField(tripNo: v),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _qty,
                decoration: InputDecoration(
                  labelText: l10n.qty,
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) => controller.updateField(qty: v),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _fat,
                      decoration: InputDecoration(
                        labelText: l10n.fatPercent,
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (v) => controller.updateField(fat: v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: l10n.fatKg,
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      child: Text(state.fatKg.isEmpty ? '-' : state.fatKg),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _snf,
                      decoration: InputDecoration(
                        labelText: l10n.snfPercent,
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      onChanged: (v) => controller.updateField(snf: v),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: InputDecorator(
                      decoration: InputDecoration(
                        labelText: l10n.snfKg,
                        border: OutlineInputBorder(),
                        isDense: true,
                      ),
                      child: Text(state.snfKg.isEmpty ? '-' : state.snfKg),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _temp,
                decoration: InputDecoration(
                  labelText: l10n.temp,
                  border: OutlineInputBorder(),
                  isDense: true,
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                onChanged: (v) => controller.updateField(temp: v),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: state.isBusy || state.isLoading
                    ? null
                    : controller.save,
                child: Text(l10n.submit),
              ),
            ],
          ),
          if (state.isLoading || state.isBusy || state.isLoadingTrip)
            const ColoredBox(
              color: Color(0x66000000),
              child: Center(child: LoadingIndicator()),
            ),
        ],
      ),
    );
  }
}

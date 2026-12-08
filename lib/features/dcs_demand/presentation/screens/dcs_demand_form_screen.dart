import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../providers/dcs_demand_providers.dart';

class DcsDemandFormScreen extends ConsumerStatefulWidget {
  const DcsDemandFormScreen({super.key, required this.args});

  final DcsDemandFormArgs args;

  @override
  ConsumerState<DcsDemandFormScreen> createState() =>
      _DcsDemandFormScreenState();
}

class _DcsDemandFormScreenState extends ConsumerState<DcsDemandFormScreen> {
  final _qty = TextEditingController();

  @override
  void dispose() {
    _qty.dispose();
    super.dispose();
  }

  Future<void> _pickDate(
    DcsDemandFormController controller,
    String? current,
  ) async {
    FocusScope.of(context).unfocus();
    final initial = AppDateUtils.tryParseApi(current) ?? DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(initial.year - 5),
      lastDate: DateTime(initial.year + 1),
    );
    if (picked != null) await controller.setDate(picked);
  }

  Future<void> _pickItem(
    DcsDemandFormState state,
    DcsDemandFormController controller,
  ) async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.selectItem,
      searchHint: l10n.searchItem,
      emptyText: l10n.noItemsFound,
      selected: state.selectedItemCode,
      icon: Icons.inventory_2_outlined,
      options: [
        for (final item in state.items)
          DbtPickerOption(
            value: item.item ?? '',
            title: _itemName(item.itemDesc, item.item),
            // The code is only worth a second line when a name is shown.
            subtitle: (item.itemDesc ?? '').trim().isEmpty
                ? ''
                : (item.item ?? ''),
            searchTerms: [item.item ?? '', item.shortDescription ?? ''],
          ),
      ],
    );
    if (picked != null) await controller.selectItem(picked);
  }

  /// Description when there is one, otherwise the code.
  static String _itemName(String? description, String? code) {
    final name = (description ?? '').trim();
    return name.isEmpty ? (code ?? '') : name;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = widget.args;
    final state = ref.watch(dcsDemandFormControllerProvider(args));
    final controller = ref.read(dcsDemandFormControllerProvider(args).notifier);
    final prefs = ref.watch(prefsServiceProvider);

    if (_qty.text != state.qty) _qty.text = state.qty;

    ref.listen<DcsDemandFormState>(dcsDemandFormControllerProvider(args), (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved) {
        context.pop();
      }
    });

    final locked = state.fieldsLocked;

    // White status-bar icons over the blue header, as on the dashboard.
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: Column(
          children: [
            DbtScreenHeader(
              title: args.isEdit ? l10n.editDcsDemand : l10n.addDcsDemand,
              subtitle: '${prefs.vendorName} [${prefs.vlcCodeUploader}]',
            ),
            Expanded(
              // Status-bar inset is already applied by the header.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? const DbtLoadingBody()
                    : LoadingOverlay(
                        isLoading: state.isBusy,
                        child: _buildForm(l10n, state, controller),
                      ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : DbtActionBar(
                child: DbtPrimaryButton(
                  label: l10n.submit,
                  icon: Icons.check_rounded,
                  onPressed: (state.isBusy || locked) ? null : controller.save,
                ),
              ),
      ),
    );
  }

  Widget _buildForm(
    AppLocalizations l10n,
    DcsDemandFormState state,
    DcsDemandFormController controller,
  ) {
    final locked = state.fieldsLocked;
    final item = state.items
        .where((i) => i.item == state.selectedItemCode)
        .firstOrNull;
    final itemTitle = _itemName(item?.itemDesc, state.selectedItemCode);

    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        Stack(
          children: [
            const Positioned(top: 0, left: 0, right: 0, child: DbtHeaderWave()),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: DbtCentered(
                child: DbtSectionCard(
                  icon: Icons.inventory_2_outlined,
                  color: const Color(0xFFF57C00),
                  title: l10n.item,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DbtFieldTile(
                        icon: Icons.calendar_month_outlined,
                        label: l10n.date,
                        value: state.date,
                        placeholder: l10n.select,
                        onTap: locked
                            ? null
                            : () => _pickDate(controller, state.date),
                      ),
                      const SizedBox(height: 12),
                      DbtSelectorTile(
                        selected: state.selectedItemCode.isNotEmpty,
                        title: itemTitle,
                        // No second line when only the code is known.
                        subtitle: itemTitle == state.selectedItemCode
                            ? ''
                            : state.selectedItemCode,
                        icon: Icons.inventory_2_outlined,
                        placeholderIcon: Icons.search_rounded,
                        placeholder: l10n.selectItem,
                        onTap: locked
                            ? null
                            : () => _pickItem(state, controller),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        if (locked)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: DbtCentered(child: DbtLockedBanner(message: l10n.locked)),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: DbtCentered(
            child: DbtSectionCard(
              icon: Icons.calculate_outlined,
              color: const Color(0xFF43A047),
              title: l10n.details,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: DbtFieldTile(
                          icon: Icons.straighten_outlined,
                          label: l10n.uom,
                          value: state.uom,
                          placeholder: '-',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DbtTextInput(
                          controller: _qty,
                          label: l10n.qty,
                          enabled: !locked,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9.]'),
                            ),
                          ],
                          onChanged: controller.setQty,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DbtFieldTile(
                          icon: Icons.sell_outlined,
                          label: l10n.rate,
                          value: state.rate,
                          placeholder: '-',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DbtFieldTile(
                          icon: Icons.payments_outlined,
                          label: l10n.amount,
                          value: state.amount,
                          placeholder: '-',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../data/models/dcs_masters_models.dart';
import '../providers/dcs_masters_providers.dart';

class DcsEditScreen extends ConsumerWidget {
  const DcsEditScreen({super.key, required this.args});

  final DcsEditArgs args;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(dcsEditControllerProvider(args));
    final controller = ref.read(dcsEditControllerProvider(args).notifier);

    ref.listen<DcsEditState>(dcsEditControllerProvider(args), (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved) {
        Navigator.of(context).pop(true);
      }
    });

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
              title: args.vlcName.isEmpty ? 'Update DCS' : args.vlcName,
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading || state.isBusy,
                  child: state.isLoading
                      ? const SizedBox.expand()
                      : ListView(
                          keyboardDismissBehavior:
                              ScrollViewKeyboardDismissBehavior.onDrag,
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
                          children: [
                            Stack(
                              children: [
                                const Positioned(
                                  top: 0,
                                  left: 0,
                                  right: 0,
                                  child: DbtHeaderWave(),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(top: 4),
                                  child: DbtCentered(
                                    child: DbtSectionCard(
                                      icon: Icons.storefront_outlined,
                                      color: const Color(0xFF1E88E5),
                                      title: 'Update DCS',
                                      child: Column(
                                        children: [
                                          _SyncedField(
                                            label: 'Uploader No',
                                            value: state.uploaderCode,
                                            enabled: false,
                                            onChanged: (_) {},
                                          ),
                                          _SyncedField(
                                            label: 'Vendor Name *',
                                            value: state.vendorName,
                                            onChanged: (v) => controller
                                                .updateField(vendorName: v),
                                          ),
                                          _MccTile(
                                            options: state.mccOptions,
                                            code: state.mccCode,
                                            onChanged: controller.selectMcc,
                                          ),
                                          _SyncedField(
                                            label: 'Mobile *',
                                            value: state.mobile,
                                            keyboardType: TextInputType.phone,
                                            maxLength: 10,
                                            onChanged: (v) => controller
                                                .updateField(mobile: v),
                                          ),
                                          if (state.noOfFarmer.isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 12,
                                              ),
                                              child: Align(
                                                alignment: Alignment.centerLeft,
                                                child: Text(
                                                  'Total Farmers :- ${state.noOfFarmer}',
                                                  style: Theme.of(
                                                    context,
                                                  ).textTheme.titleSmall,
                                                ),
                                              ),
                                            ),
                                          SwitchListTile(
                                            contentPadding: EdgeInsets.zero,
                                            title: Text(
                                              state.active
                                                  ? 'Active'
                                                  : 'Inactive',
                                            ),
                                            value: state.active,
                                            onChanged: (v) => controller
                                                .updateField(active: v),
                                          ),
                                          SwitchListTile(
                                            contentPadding: EdgeInsets.zero,
                                            title: Text(
                                              state.autoFarmerCollection
                                                  ? 'Auto farmer collection'
                                                  : 'Manual farmer collection',
                                            ),
                                            value: state.autoFarmerCollection,
                                            onChanged: (v) =>
                                                controller.updateField(
                                                  autoFarmerCollection: v,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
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
        ),
        bottomNavigationBar: DbtActionBar(
          child: DbtPrimaryButton(
            label: l10n.save,
            icon: Icons.save_outlined,
            onPressed: state.isLoading || state.isBusy ? null : controller.save,
          ),
        ),
      ),
    );
  }
}

class _SyncedField extends StatefulWidget {
  const _SyncedField({
    required this.label,
    required this.value,
    required this.onChanged,
    this.enabled = true,
    this.keyboardType,
    this.maxLength,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final TextInputType? keyboardType;
  final int? maxLength;

  @override
  State<_SyncedField> createState() => _SyncedFieldState();
}

class _SyncedFieldState extends State<_SyncedField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(covariant _SyncedField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.text = widget.value;
      _controller.selection = TextSelection.collapsed(
        offset: widget.value.length,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DbtTextInput(
        controller: _controller,
        label: widget.label,
        enabled: widget.enabled,
        keyboardType: widget.keyboardType,
        maxLength: widget.maxLength,
        onChanged: widget.onChanged,
      ),
    );
  }
}

class _MccTile extends StatelessWidget {
  const _MccTile({
    required this.options,
    required this.code,
    required this.onChanged,
  });

  final List<MccListItem> options;
  final String code;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = _selectedName();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const DbtFieldLabel('MCC'),
          DbtSelectorTile(
            selected: name.isNotEmpty,
            title: name,
            placeholder: l10n.select,
            icon: Icons.warehouse_outlined,
            placeholderIcon: Icons.warehouse_outlined,
            onTap: () => _pick(context),
          ),
        ],
      ),
    );
  }

  String _selectedName() {
    for (final option in options) {
      if (option.mccCode == code && code.isNotEmpty) {
        return option.mccName ?? option.mccCode ?? '';
      }
    }
    return '';
  }

  Future<void> _pick(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final choices = options.where((e) => (e.mccCode ?? '').isNotEmpty);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: 'MCC',
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: choices.any((e) => e.mccCode == code) ? code : null,
      options: [
        for (final option in choices)
          DbtPickerOption(
            value: option.mccCode!,
            title: option.mccName ?? option.mccCode!,
            searchTerms: [option.mccCode!],
          ),
      ],
    );
    if (picked != null) onChanged(picked);
  }
}

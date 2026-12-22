import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../data/models/farmer_registration_models.dart';
import '../providers/farmer_form_providers.dart';

class FarmerFormScreen extends ConsumerWidget {
  const FarmerFormScreen({super.key, required this.args});

  final FarmerFormArgs args;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(farmerFormControllerProvider(args));
    final controller = ref.read(farmerFormControllerProvider(args).notifier);

    ref.listen<FarmerFormState>(farmerFormControllerProvider(args), (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved) {
        Navigator.of(context).pop(true);
      }
    });

    const janPlaceholder = 'Please Verify Jan Aadhar';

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
              title: args.isEdit ? l10n.editFarmer : l10n.addFarmer,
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
                                      icon: Icons.person_outline,
                                      color: const Color(0xFF1E88E5),
                                      title: l10n.personal,
                                      child: Column(
                                        children: [
                                          _SyncedField(
                                            label: l10n.mpNumber,
                                            value: state.mpUploaderCode,
                                            enabled: !state.lockUploader,
                                            onChanged: (v) => controller
                                                .updateField(mpUploaderCode: v),
                                          ),
                                          _SyncedField(
                                            label: l10n.mpNameRequired,
                                            value: state.mpName,
                                            textCapitalization:
                                                TextCapitalization.words,
                                            onChanged: (v) => controller
                                                .updateField(mpName: v),
                                          ),
                                          _SyncedField(
                                            label: l10n.mpNameHindi,
                                            value: state.mpNameHindi,
                                            onChanged: (v) => controller
                                                .updateField(mpNameHindi: v),
                                          ),
                                          _SyncedField(
                                            label: l10n.jaVerify,
                                            value: state.janVerify.isNotEmpty
                                                ? state.janVerify
                                                : janPlaceholder,
                                            enabled: false,
                                            onChanged: (_) {},
                                          ),
                                          _SyncedField(
                                            label: l10n.fatherName,
                                            value: state.fatherName,
                                            onChanged: (v) => controller
                                                .updateField(fatherName: v),
                                          ),
                                          DbtFieldLabel(l10n.gender),
                                          DbtSegmentedChoice(
                                            options: const [
                                              DbtChoice(value: 'M', label: 'M'),
                                              DbtChoice(value: 'F', label: 'F'),
                                            ],
                                            selected: state.gender,
                                            onSelected: (v) => controller
                                                .updateField(gender: v),
                                          ),
                                          const SizedBox(height: 12),
                                          _AgeTile(
                                            age: state.age,
                                            onAge: (v) =>
                                                controller.updateField(age: v),
                                          ),
                                          _SyncedField(
                                            label: state.janMandatory
                                                ? l10n.janAadhaarRequired
                                                : l10n.janAadhaar,
                                            value: state.janAadhar,
                                            enabled: !state.isJanAadharLocked,
                                            keyboardType: TextInputType.number,
                                            onChanged: (v) => controller
                                                .updateField(janAadhar: v),
                                          ),
                                          _SyncedField(
                                            label: l10n.jaAccountNo,
                                            value: state.janAcc.isNotEmpty
                                                ? state.janAcc
                                                : janPlaceholder,
                                            enabled: false,
                                            onChanged: (_) {},
                                          ),
                                          _SyncedField(
                                            label: l10n.jaIfsc,
                                            value: state.janIfsc.isNotEmpty
                                                ? state.janIfsc
                                                : janPlaceholder,
                                            enabled: false,
                                            onChanged: (_) {},
                                          ),
                                          _SyncedField(
                                            label: l10n.jaBankName,
                                            value: state.janBankName.isNotEmpty
                                                ? state.janBankName
                                                : janPlaceholder,
                                            enabled: false,
                                            onChanged: (_) {},
                                          ),
                                          _SyncedField(
                                            label: l10n.mobileRequired,
                                            value: state.mobile,
                                            keyboardType: TextInputType.phone,
                                            maxLength: 10,
                                            onChanged: (v) => controller
                                                .updateField(mobile: v),
                                          ),
                                          _SyncedField(
                                            label: l10n.address,
                                            value: state.address,
                                            maxLines: 2,
                                            onChanged: (v) => controller
                                                .updateField(address: v),
                                          ),
                                          _SyncedField(
                                            label: l10n.aadhaar,
                                            value: state.aadhar,
                                            keyboardType: TextInputType.number,
                                            maxLength: 12,
                                            onChanged: (v) => controller
                                                .updateField(aadhar: v),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            DbtCentered(
                              child: DbtSectionCard(
                                icon: Icons.account_balance_outlined,
                                color: const Color(0xFF6D4C41),
                                title: l10n.bank,
                                child: Column(
                                  children: [
                                    _SyncedField(
                                      label: l10n.bankIfscRequired,
                                      value: state.bankIfsc,
                                      enabled: !state.bankLocked,
                                      textCapitalization:
                                          TextCapitalization.characters,
                                      maxLength: 11,
                                      onChanged: controller.onIfscChanged,
                                    ),
                                    _SyncedField(
                                      label: l10n.bankName,
                                      value: state.bankName,
                                      enabled: !state.bankLocked,
                                      onChanged: (v) =>
                                          controller.updateField(bankName: v),
                                    ),
                                    _SyncedField(
                                      label: l10n.bankAccountRequired,
                                      value: state.bankAccount,
                                      enabled: !state.bankLocked,
                                      keyboardType: TextInputType.number,
                                      onChanged: (v) => controller.updateField(
                                        bankAccount: v,
                                      ),
                                    ),
                                    SwitchListTile(
                                      contentPadding: EdgeInsets.zero,
                                      title: Text(l10n.inactive),
                                      value: state.inActive,
                                      onChanged: (v) =>
                                          controller.updateField(inActive: v),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 14),
                            DbtCentered(
                              child: DbtSectionCard(
                                icon: Icons.place_outlined,
                                color: const Color(0xFF00897B),
                                title: l10n.locationMasters,
                                child: Column(
                                  children: [
                                    _MasterTile(
                                      label: l10n.casteCategory,
                                      options: state.castOptions,
                                      code: state.castCode,
                                      onChanged: (c) =>
                                          controller.updateField(castCode: c),
                                    ),
                                    _MasterTile(
                                      label: l10n.district,
                                      options: state.districtOptions,
                                      code: state.districtCode,
                                      onChanged: (c) => controller.updateField(
                                        districtCode: c,
                                      ),
                                    ),
                                    _MasterTile(
                                      label: l10n.zone,
                                      options: state.zoneOptions,
                                      code: state.zoneCode,
                                      onChanged: (c) =>
                                          controller.updateField(zoneCode: c),
                                    ),
                                    _MasterTile(
                                      label: l10n.block,
                                      options: state.blockOptions,
                                      code: state.blockCode,
                                      onChanged: (c) =>
                                          controller.updateField(blockCode: c),
                                    ),
                                    _MasterTile(
                                      label: l10n.revenueVillage,
                                      options: state.villageOptions,
                                      code: state.villageCode,
                                      onChanged: (c) => controller.updateField(
                                        villageCode: c,
                                      ),
                                    ),
                                    _MasterTile(
                                      label: l10n.gramPanchayat,
                                      options: state.panchayatOptions,
                                      code: state.panchayatCode,
                                      onChanged: (c) => controller.updateField(
                                        panchayatCode: c,
                                      ),
                                    ),
                                    _MasterTile(
                                      label: l10n.panchayatSamiti,
                                      options: state.samitiOptions,
                                      code: state.samitiCode,
                                      onChanged: (c) =>
                                          controller.updateField(samitiCode: c),
                                    ),
                                    _MasterTile(
                                      label: l10n.vidhanSabha,
                                      options: state.vidhanOptions,
                                      code: state.vidhanCode,
                                      onChanged: (c) =>
                                          controller.updateField(vidhanCode: c),
                                    ),
                                  ],
                                ),
                              ),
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
    this.maxLines = 1,
    this.textCapitalization = TextCapitalization.none,
  });

  final String label;
  final String value;
  final ValueChanged<String> onChanged;
  final bool enabled;
  final TextInputType? keyboardType;
  final int? maxLength;
  final int maxLines;
  final TextCapitalization textCapitalization;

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
        maxLines: widget.maxLines,
        textCapitalization: widget.textCapitalization,
        onChanged: widget.onChanged,
      ),
    );
  }
}

class _AgeTile extends StatelessWidget {
  const _AgeTile({required this.age, required this.onAge});

  final String age;
  final ValueChanged<String> onAge;

  Future<void> _pickDob(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 25),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
    );
    if (picked == null) return;
    var years = now.year - picked.year;
    if (now.month < picked.month ||
        (now.month == picked.month && now.day < picked.day)) {
      years--;
    }
    onAge(years.toString());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DbtFieldTile(
        icon: Icons.cake_outlined,
        label: l10n.age,
        value: age.isEmpty ? null : age,
        placeholder: l10n.select,
        onTap: () => _pickDob(context),
      ),
    );
  }
}

class _MasterTile extends StatelessWidget {
  const _MasterTile({
    required this.label,
    required this.options,
    required this.code,
    required this.onChanged,
  });

  final String label;
  final List<MasterOption> options;
  final String code;
  final ValueChanged<String> onChanged;

  Future<void> _pick(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final choices = options.where((o) => (o.code ?? '').isNotEmpty).toList();
    final selected = choices.any((o) => o.code == code) ? code : null;
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: label,
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: selected,
      options: [
        for (final option in choices)
          DbtPickerOption(
            value: option.code!,
            title: option.name ?? option.code!,
            searchTerms: [option.code!],
          ),
      ],
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final match = options.where((o) => o.code == code && code.isNotEmpty);
    final selected = match.isEmpty ? null : match.first;
    final title = selected?.name ?? selected?.code ?? '';
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DbtFieldLabel(label),
          DbtSelectorTile(
            selected: title.isNotEmpty,
            title: title,
            placeholder: l10n.select,
            icon: Icons.place_outlined,
            placeholderIcon: Icons.place_outlined,
            onTap: () => _pick(context),
          ),
        ],
      ),
    );
  }
}

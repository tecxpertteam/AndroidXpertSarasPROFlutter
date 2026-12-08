import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../providers/amcu_form_args.dart';
import '../providers/amcu_providers.dart';

/// Native `ActivityAddAMCU` — milk analyzer + weighing machine details.
class AmcuDetailsScreen extends ConsumerStatefulWidget {
  const AmcuDetailsScreen({super.key, required this.args});

  final AmcuFormArgs args;

  @override
  ConsumerState<AmcuDetailsScreen> createState() => _AmcuDetailsScreenState();
}

class _AmcuDetailsScreenState extends ConsumerState<AmcuDetailsScreen> {
  late final TextEditingController _amcuSerial;
  late final TextEditingController _amcuExtra1;
  late final TextEditingController _amcuExtra2;
  late final TextEditingController _amcuExtra3;
  late final TextEditingController _weighingSerial;
  late final TextEditingController _weighingExtra1;
  late final TextEditingController _weighingExtra2;
  late final TextEditingController _weighingExtra3;

  @override
  void initState() {
    super.initState();
    final a = widget.args;
    _amcuSerial = TextEditingController(text: a.amcuSerial);
    _amcuExtra1 = TextEditingController(text: a.amcuExtra1);
    _amcuExtra2 = TextEditingController(text: a.amcuExtra2);
    _amcuExtra3 = TextEditingController(text: a.amcuExtra3);
    _weighingSerial = TextEditingController(text: a.weighingSerial);
    _weighingExtra1 = TextEditingController(text: a.weighingExtra1);
    _weighingExtra2 = TextEditingController(text: a.weighingExtra2);
    _weighingExtra3 = TextEditingController(text: a.weighingExtra3);
  }

  @override
  void dispose() {
    _amcuSerial.dispose();
    _amcuExtra1.dispose();
    _amcuExtra2.dispose();
    _amcuExtra3.dispose();
    _weighingSerial.dispose();
    _weighingExtra1.dispose();
    _weighingExtra2.dispose();
    _weighingExtra3.dispose();
    super.dispose();
  }

  void _syncClearedFields(AmcuFormState state) {
    if (state.isAmcu == '0') {
      if (_amcuSerial.text.isNotEmpty) _amcuSerial.clear();
      if (_amcuExtra1.text.isNotEmpty) _amcuExtra1.clear();
      if (_amcuExtra2.text.isNotEmpty) _amcuExtra2.clear();
      if (_amcuExtra3.text.isNotEmpty) _amcuExtra3.clear();
    }
    if (state.isWeighing == '0') {
      if (_weighingSerial.text.isNotEmpty) _weighingSerial.clear();
      if (_weighingExtra1.text.isNotEmpty) _weighingExtra1.clear();
      if (_weighingExtra2.text.isNotEmpty) _weighingExtra2.clear();
      if (_weighingExtra3.text.isNotEmpty) _weighingExtra3.clear();
    }
  }

  Future<void> _pickBrand(
    BuildContext context, {
    required String title,
    required List<String> names,
    required String selected,
    required ValueChanged<String?> onSelected,
  }) async {
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: title,
      searchHint: l10n.search,
      emptyText: l10n.noRecordFound,
      selected: selected.isEmpty ? null : selected,
      options: [
        for (final name in names) DbtPickerOption(value: name, title: name),
      ],
    );
    if (picked != null) onSelected(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(amcuFormControllerProvider(widget.args));
    final controller = ref.read(
      amcuFormControllerProvider(widget.args).notifier,
    );

    ref.listen<AmcuFormState>(amcuFormControllerProvider(widget.args), (
      prev,
      next,
    ) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.saved && next.saved != prev?.saved && context.mounted) {
        context.pop(true);
      }
      _syncClearedFields(next);
    });

    final amcuNames = state.amcuBrands
        .map((e) => e.name?.trim() ?? '')
        .where((e) => e.isNotEmpty)
        .toList();
    final weighingNames = state.weighingBrands
        .map((e) => e.name?.trim() ?? '')
        .where((e) => e.isNotEmpty)
        .toList();
    final availability = [
      DbtChoice(value: '1', label: l10n.available),
      DbtChoice(value: '0', label: l10n.notAvailable),
    ];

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
              title: l10n.amcuDetails,
              subtitle: '${widget.args.customerName}(${widget.args.vlcCode})',
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: LoadingOverlay(
                  isLoading: state.isLoading || state.isBusy,
                  child: ListView(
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
                                icon: Icons.science_outlined,
                                color: const Color(0xFF1E88E5),
                                title: l10n.milkAnalyzerAvailability,
                                child: Column(
                                  children: [
                                    DbtSegmentedChoice(
                                      options: availability,
                                      selected: state.isAmcu,
                                      onSelected: controller.setIsAmcu,
                                    ),
                                    if (state.isAmcu == '1') ...[
                                      const SizedBox(height: 12),
                                      DbtFieldLabel(l10n.milkAnalyzerBrand),
                                      DbtSelectorTile(
                                        selected: state.amcuBrand.isNotEmpty,
                                        title: state.amcuBrand,
                                        placeholder: l10n.select,
                                        icon: Icons
                                            .precision_manufacturing_outlined,
                                        placeholderIcon: Icons
                                            .precision_manufacturing_outlined,
                                        onTap: () => _pickBrand(
                                          context,
                                          title: l10n.milkAnalyzerBrand,
                                          names: amcuNames,
                                          selected: state.amcuBrand,
                                          onSelected: controller.setAmcuBrand,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      DbtTextInput(
                                        controller: _amcuSerial,
                                        label: l10n.serialNumber,
                                        onChanged: controller.setAmcuSerial,
                                      ),
                                      const SizedBox(height: 12),
                                      DbtTextInput(
                                        controller: _amcuExtra1,
                                        label:
                                            state.heading1?.isNotEmpty == true
                                            ? state.heading1!
                                            : l10n.extra1,
                                        onChanged: controller.setAmcuExtra1,
                                      ),
                                      const SizedBox(height: 12),
                                      DbtTextInput(
                                        controller: _amcuExtra2,
                                        label:
                                            state.heading2?.isNotEmpty == true
                                            ? state.heading2!
                                            : l10n.extra2,
                                        onChanged: controller.setAmcuExtra2,
                                      ),
                                      const SizedBox(height: 12),
                                      DbtTextInput(
                                        controller: _amcuExtra3,
                                        label:
                                            state.heading3?.isNotEmpty == true
                                            ? state.heading3!
                                            : l10n.extra3,
                                        onChanged: controller.setAmcuExtra3,
                                      ),
                                      if (state.amcuPhotoBytes != null) ...[
                                        const SizedBox(height: 12),
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                          child: Image.memory(
                                            state.amcuPhotoBytes!,
                                            height: 160,
                                            width: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ],
                                      const SizedBox(height: 8),
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: OutlinedButton.icon(
                                          onPressed: state.isBusy
                                              ? null
                                              : controller.captureAmcuPhoto,
                                          icon: const Icon(
                                            Icons.photo_camera_outlined,
                                          ),
                                          label: Text(l10n.takePhoto),
                                        ),
                                      ),
                                    ],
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
                          icon: Icons.scale_outlined,
                          color: const Color(0xFF00897B),
                          title: l10n.weighingMachineAvailability,
                          child: Column(
                            children: [
                              DbtSegmentedChoice(
                                options: availability,
                                selected: state.isWeighing,
                                onSelected: controller.setIsWeighing,
                              ),
                              if (state.isWeighing == '1') ...[
                                const SizedBox(height: 12),
                                DbtFieldLabel(l10n.weighingMachineBrand),
                                DbtSelectorTile(
                                  selected: state.weighingBrand.isNotEmpty,
                                  title: state.weighingBrand,
                                  placeholder: l10n.select,
                                  icon: Icons.scale_outlined,
                                  placeholderIcon: Icons.scale_outlined,
                                  onTap: () => _pickBrand(
                                    context,
                                    title: l10n.weighingMachineBrand,
                                    names: weighingNames,
                                    selected: state.weighingBrand,
                                    onSelected: controller.setWeighingBrand,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                DbtTextInput(
                                  controller: _weighingSerial,
                                  label: l10n.serialNumber,
                                  onChanged: controller.setWeighingSerial,
                                ),
                                const SizedBox(height: 12),
                                DbtTextInput(
                                  controller: _weighingExtra1,
                                  label: state.heading1?.isNotEmpty == true
                                      ? state.heading1!
                                      : l10n.extra1,
                                  onChanged: controller.setWeighingExtra1,
                                ),
                                const SizedBox(height: 12),
                                DbtTextInput(
                                  controller: _weighingExtra2,
                                  label: state.heading2?.isNotEmpty == true
                                      ? state.heading2!
                                      : l10n.extra2,
                                  onChanged: controller.setWeighingExtra2,
                                ),
                                const SizedBox(height: 12),
                                DbtTextInput(
                                  controller: _weighingExtra3,
                                  label: state.heading3?.isNotEmpty == true
                                      ? state.heading3!
                                      : l10n.extra3,
                                  onChanged: controller.setWeighingExtra3,
                                ),
                                if (state.weighingPhotoBytes != null) ...[
                                  const SizedBox(height: 12),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Image.memory(
                                      state.weighingPhotoBytes!,
                                      height: 160,
                                      width: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 8),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: OutlinedButton.icon(
                                    onPressed: state.isBusy
                                        ? null
                                        : controller.captureWeighingPhoto,
                                    icon: const Icon(
                                      Icons.photo_camera_outlined,
                                    ),
                                    label: Text(l10n.takePhoto),
                                  ),
                                ),
                              ],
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
            label: l10n.submit,
            icon: Icons.check_rounded,
            onPressed: state.isBusy ? null : controller.submit,
          ),
        ),
      ),
    );
  }
}

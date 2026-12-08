import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/dbt_entry_providers.dart';
import '../widgets/dbt_entry_chrome.dart';
import '../widgets/dbt_entry_form_widgets.dart';
import '../widgets/dbt_entry_summary_card.dart';
import '../widgets/dbt_farmer_picker_sheet.dart';
import '../widgets/purchase_register_photo_flow.dart';

class DbtEntryScreen extends ConsumerStatefulWidget {
  const DbtEntryScreen({super.key, this.args});

  /// When opened from Admin, VLC/MCC come from the selected row.
  final DbtEntryArgs? args;

  @override
  ConsumerState<DbtEntryScreen> createState() => _DbtEntryScreenState();
}

class _DbtEntryScreenState extends ConsumerState<DbtEntryScreen> {
  final _qtyController = TextEditingController();

  @override
  void dispose() {
    _qtyController.dispose();
    super.dispose();
  }

  DbtEntryArgs _args() {
    if (widget.args != null) return widget.args!;
    final prefs = ref.read(prefsServiceProvider);
    return DbtEntryArgs(
      vlcCode: prefs.vlcCodeUploader,
      vlcName: prefs.vendorName,
      mccCode: prefs.mccCode,
    );
  }

  Future<void> _pickDate(DbtEntryController controller) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1),
    );
    if (picked != null) {
      await controller.selectFromDate(picked);
    }
  }

  Future<void> _pickFarmer(
    DbtEntryState state,
    DbtEntryController controller,
  ) async {
    FocusScope.of(context).unfocus();
    final picked = await showDbtFarmerPicker(
      context: context,
      farmers: state.farmers,
      selected: state.selectedFarmer,
    );
    if (picked != null) await controller.selectFarmer(picked);
  }

  TextInputType _qtyInputType(String decimalSetting) {
    if (decimalSetting == '0') return TextInputType.number;
    return const TextInputType.numberWithOptions(decimal: true);
  }

  List<TextInputFormatter> _qtyFormatters(String decimalSetting) {
    if (decimalSetting == '0') {
      return [FilteringTextInputFormatter.digitsOnly];
    }
    if (decimalSetting == '1') {
      return [FilteringTextInputFormatter.allow(RegExp(r'^\d{0,7}'))];
    }
    return [FilteringTextInputFormatter.allow(RegExp(r'^\d{0,7}(\.\d{0,1})?'))];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = _args();
    final prefs = ref.watch(prefsServiceProvider);
    final decimalSetting = prefs.getString(StorageKeys.prefDecimalSetting);
    final state = ref.watch(dbtEntryControllerProvider(args));
    final controller = ref.read(dbtEntryControllerProvider(args).notifier);

    ref.listen<DbtEntryState>(dbtEntryControllerProvider(args), (prev, next) {
      if (next.message != null && next.message != prev?.message) {
        context.showSnackBar(next.message!, isError: next.isError);
      }
      if (next.qty != prev?.qty && _qtyController.text != next.qty) {
        _qtyController.text = next.qty;
        _qtyController.selection = TextSelection.fromPosition(
          TextPosition(offset: _qtyController.text.length),
        );
      }
      if (next.needsPurchasePhoto &&
          next.needsPurchasePhoto != prev?.needsPurchasePhoto) {
        controller.clearPurchasePhotoPrompt();
        PurchaseRegisterPhotoFlow.run(
          context: context,
          upload: (file, farmers) => controller.uploadPurchaseRegisterPhoto(
            file: file,
            totalFarmers: farmers,
          ),
        );
      }
    });

    final actionsEnabled = !state.actionsLocked && !state.isBusy;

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
              title: l10n.menuDbtEntry,
              subtitle: '${args.vlcName} [${args.vlcCode}]',
            ),
            Expanded(
              // Status-bar inset is already applied by the header.
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: state.isLoading
                    ? DbtLoadingBody(message: l10n.loadingFarmers)
                    : LoadingOverlay(
                        isLoading: state.isBusy,
                        child: _buildForm(
                          l10n: l10n,
                          state: state,
                          controller: controller,
                          decimalSetting: decimalSetting,
                        ),
                      ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: state.isLoading
            ? null
            : DbtActionBar(
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: DbtDeleteButton(
                        label: l10n.delete,
                        onPressed: actionsEnabled ? controller.delete : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 3,
                      child: DbtPrimaryButton(
                        label: l10n.save,
                        icon: Icons.check_rounded,
                        onPressed: actionsEnabled ? controller.save : null,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildForm({
    required AppLocalizations l10n,
    required DbtEntryState state,
    required DbtEntryController controller,
    required String decimalSetting,
  }) {
    final farmer = state.selectedFarmer;
    final fatherName = (farmer?.fatherName ?? '').trim();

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
                child: DbtEntrySummaryCard(
                  farmers: state.summaryFarmers,
                  qty: state.summaryQty,
                  amount: state.summaryAmount,
                  badge: '${l10n.billedQty}: ${state.billedQty}',
                ),
              ),
            ),
          ],
        ),
        if (state.actionsLocked)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
            child: DbtCentered(
              child: DbtLockedBanner(message: l10n.dbtEntryLocked),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: DbtCentered(
            child: DbtSectionCard(
              icon: Icons.event_note_outlined,
              color: const Color(0xFF1E88E5),
              title: l10n.paymentCycle,
              child: Row(
                children: [
                  Expanded(
                    child: DbtFieldTile(
                      icon: Icons.calendar_month_outlined,
                      label: l10n.fromDate,
                      value: state.fromDate,
                      placeholder: l10n.select,
                      onTap: () => _pickDate(controller),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DbtFieldTile(
                      icon: Icons.event_available_outlined,
                      label: l10n.toDate,
                      value: state.toDate,
                      placeholder: '—',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: DbtCentered(
            child: DbtSectionCard(
              icon: Icons.person_outline_rounded,
              color: const Color(0xFF7E57C2),
              title: l10n.farmer,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DbtSelectorTile(
                    selected: farmer != null,
                    title: (farmer?.mpName ?? '').trim(),
                    subtitle: (farmer?.mpCodeVlcUploader ?? '').trim(),
                    placeholder: l10n.selectFarmer,
                    onTap: () => _pickFarmer(state, controller),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DbtFieldTile(
                          icon: Icons.badge_outlined,
                          label: l10n.fatherName,
                          // A selected farmer without a father name is
                          // flagged, as before.
                          value: farmer == null
                              ? null
                              : (fatherName.isEmpty ? l10n.na : fatherName),
                          placeholder: '—',
                          valueColor: farmer != null && fatherName.isEmpty
                              ? context.colorScheme.error
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DbtFieldTile(
                          icon: Icons.scale_outlined,
                          label: l10n.actualQty,
                          value: state.actualQty,
                          placeholder: '—',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  AppTextField(
                    controller: _qtyController,
                    label: l10n.quantity,
                    hint: l10n.enterQuantity,
                    keyboardType: _qtyInputType(decimalSetting),
                    inputFormatters: _qtyFormatters(decimalSetting),
                    prefixIcon: Icons.edit_outlined,
                    enabled: !state.actionsLocked && !state.isBusy,
                    onChanged: controller.updateQty,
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

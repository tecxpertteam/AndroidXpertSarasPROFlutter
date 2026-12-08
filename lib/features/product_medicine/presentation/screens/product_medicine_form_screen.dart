import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/core_providers.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_chrome.dart';
import '../../../dbt_entry/presentation/widgets/dbt_entry_form_widgets.dart';
import '../../../dbt_entry/presentation/widgets/dbt_farmer_picker_sheet.dart';
import '../../domain/sale_request_kind.dart';
import '../providers/product_medicine_providers.dart';

/// Add or view a Product/Medicine request, or a Farmer Sale, depending on
/// the args' kind.
class ProductMedicineFormScreen extends ConsumerStatefulWidget {
  const ProductMedicineFormScreen({super.key, required this.args});

  final ProductMedicineFormArgs args;

  @override
  ConsumerState<ProductMedicineFormScreen> createState() =>
      _ProductMedicineFormScreenState();
}

class _ProductMedicineFormScreenState
    extends ConsumerState<ProductMedicineFormScreen> {
  final _qty = TextEditingController();

  bool get _isSale => widget.args.kind == SaleRequestKind.farmerSale;

  @override
  void dispose() {
    _qty.dispose();
    super.dispose();
  }

  Future<void> _confirmDelete(ProductMedicineFormController controller) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.delete),
        content: Text(
          _isSale ? l10n.deleteSaleConfirm : l10n.deleteRequestConfirm,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (ok == true) await controller.delete();
  }

  Future<void> _pickFarmer(
    ProductMedicineFormState state,
    ProductMedicineFormController controller,
  ) async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.selectFarmer,
      searchHint: l10n.searchFarmer,
      emptyText: l10n.noFarmersFound,
      selected: state.mpUploaderCode,
      options: [
        for (final farmer in state.farmers)
          dbtFarmerOption(
            value: farmer.mpCodeVlcUploader ?? '',
            name: farmer.mpName,
            code: farmer.mpCodeVlcUploader,
          ),
      ],
    );
    if (picked != null) controller.selectFarmer(picked);
  }

  Future<void> _pickProduct(
    ProductMedicineFormState state,
    ProductMedicineFormController controller,
  ) async {
    FocusScope.of(context).unfocus();
    final l10n = AppLocalizations.of(context);
    final picked = await showDbtOptionPicker<String>(
      context: context,
      title: l10n.selectProduct,
      searchHint: l10n.searchProduct,
      emptyText: l10n.noProductsFound,
      selected: state.itemCode,
      icon: Icons.medication_outlined,
      options: [
        for (final item in state.items)
          DbtPickerOption(
            value: item.itemCode ?? '',
            title: item.itemDesc ?? item.itemCode ?? '',
            // The code is only worth a second line when a name is shown.
            subtitle: item.itemDesc == null ? '' : (item.itemCode ?? ''),
            searchTerms: [item.itemCode ?? '', item.shortDescription ?? ''],
          ),
      ],
    );
    if (picked != null) controller.selectItem(picked);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = widget.args;
    final state = ref.watch(productMedicineFormControllerProvider(args));
    final controller = ref.read(
      productMedicineFormControllerProvider(args).notifier,
    );
    final prefs = ref.watch(prefsServiceProvider);

    if (_qty.text != state.qty) {
      _qty.text = state.qty;
    }

    ref.listen<ProductMedicineFormState>(
      productMedicineFormControllerProvider(args),
      (prev, next) {
        if (next.message != null && next.message != prev?.message) {
          context.showSnackBar(next.message!, isError: next.isError);
        }
        if ((next.saved && next.saved != prev?.saved) ||
            (next.deleted && next.deleted != prev?.deleted)) {
          context.pop();
        }
      },
    );

    final String title;
    if (_isSale) {
      title = args.isEdit ? l10n.editSale : l10n.addSale;
    } else {
      title = args.isEdit ? l10n.editRequest : l10n.addRequest;
    }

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
              title: title,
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
                child: Row(
                  children: [
                    if (args.isEdit) ...[
                      Expanded(
                        flex: 2,
                        child: DbtDeleteButton(
                          label: l10n.delete,
                          onPressed: state.isBusy
                              ? null
                              : () => _confirmDelete(controller),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      flex: 3,
                      child: DbtPrimaryButton(
                        label: l10n.submit,
                        icon: Icons.check_rounded,
                        onPressed: state.isBusy ? null : controller.save,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildForm(
    AppLocalizations l10n,
    ProductMedicineFormState state,
    ProductMedicineFormController controller,
  ) {
    // Farmer and product are fixed once a request exists.
    final canChoose = !widget.args.isEdit;

    final farmer = state.farmers
        .where((f) => f.mpCodeVlcUploader == state.mpUploaderCode)
        .firstOrNull;
    final farmerName = (farmer?.mpName ?? state.mpName).trim();

    final item = state.items
        .where((i) => i.itemCode == state.itemCode)
        .firstOrNull;
    final itemName = (item?.itemDesc ?? state.itemDesc).trim();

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
                  icon: Icons.person_outline_rounded,
                  color: const Color(0xFF7E57C2),
                  title: l10n.farmer,
                  child: DbtSelectorTile(
                    selected: state.mpUploaderCode.isNotEmpty,
                    title: farmerName,
                    subtitle: state.mpUploaderCode,
                    placeholder: l10n.selectFarmer,
                    onTap: canChoose
                        ? () => _pickFarmer(state, controller)
                        : null,
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
          child: DbtCentered(
            child: DbtSectionCard(
              icon: Icons.medication_outlined,
              color: const Color(0xFF00A99D),
              title: l10n.product,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DbtSelectorTile(
                    selected: state.itemCode.isNotEmpty,
                    title: itemName,
                    subtitle: state.itemCode,
                    icon: Icons.medication_outlined,
                    placeholderIcon: Icons.search_rounded,
                    placeholder: l10n.selectProduct,
                    onTap: canChoose
                        ? () => _pickProduct(state, controller)
                        : null,
                  ),
                  const SizedBox(height: 12),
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
                          enabled: !state.qtyLocked,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: controller.setQty,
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
